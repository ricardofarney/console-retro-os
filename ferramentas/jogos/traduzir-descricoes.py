# -*- coding: utf-8 -*-
"""Arcadia: traduz as descricoes dos jogos (ingles -> portugues) sem internet.

Usa o modelo Argos Translate en->pt (CTranslate2 + SentencePiece), baixado em
ferramentas-externas/tradutor (ver ORIGEM.txt la). Gera um cache JSON {texto_ingles: texto_pt}
que o traduzir-gamelists.py aplica nas listas. O cache e salvo aos poucos: rodar de novo continua
de onde parou.

Uso: python traduzir-descricoes.py <pasta_tradutor> <pasta_gamelists> <cache.json> [limite]
"""
import glob
import html
import json
import os
import re
import sys
import time

TRADUTOR = sys.argv[1]
sys.path.insert(0, os.path.join(TRADUTOR, "pylib"))
import ctranslate2  # noqa: E402
import sentencepiece  # noqa: E402

MODELO = os.path.join(TRADUTOR, "modelo", "translate-en_pt-1_9")


def frases(paragrafo):
    # divide em frases no ponto/!/? seguido de espaco e maiuscula (sem quebrar "Dr." ou "U.S.")
    partes = re.split(r"(?<=[.!?])\s+(?=[\"'(\[]?[A-Z0-9])", paragrafo.strip())
    return [p for p in partes if p]


def main():
    pasta, cache_arq = sys.argv[2], sys.argv[3]
    limite = int(sys.argv[4]) if len(sys.argv) > 4 else 0

    textos = []
    vistos = set()
    for arq in sorted(glob.glob(os.path.join(pasta, "*", "gamelist.xml"))):
        for m in re.finditer(r"<desc>([^<]*)</desc>", open(arq, encoding="utf-8").read()):
            t = html.unescape(m.group(1))
            if t.strip() and t not in vistos:
                vistos.add(t)
                textos.append(t)

    cache = {}
    if os.path.exists(cache_arq):
        cache = json.load(open(cache_arq, encoding="utf-8"))
    faltam = [t for t in textos if t not in cache]
    if limite:
        faltam = faltam[:limite]
    print("descricoes unicas: %d, ja traduzidas: %d, faltam: %d" % (len(textos), len(textos) - len([t for t in textos if t not in cache]), len(faltam)), flush=True)

    sp = sentencepiece.SentencePieceProcessor(model_file=os.path.join(MODELO, "sentencepiece.model"))
    tr = ctranslate2.Translator(os.path.join(MODELO, "model"), device="cpu", compute_type="int8",
                                inter_threads=4, intra_threads=4)

    inicio = time.time()
    LOTE = 200  # descricoes por vez
    for i in range(0, len(faltam), LOTE):
        lote = faltam[i:i + LOTE]
        # cada descricao -> paragrafos (linhas) -> frases
        mapa = []  # (indice_desc, indice_linha, texto_frase ou None para linha vazia)
        todas = []
        for d, texto in enumerate(lote):
            for l, linha in enumerate(texto.split("\n")):
                fs = frases(linha)
                if not fs:
                    mapa.append((d, l, None))
                for f in fs:
                    mapa.append((d, l, len(todas)))
                    todas.append(f)
        tokens = [sp.encode(f, out_type=str)[:400] for f in todas]
        res = tr.translate_batch(tokens, beam_size=2, max_batch_size=64, batch_type="examples",
                                 max_decoding_length=512, repetition_penalty=1.1)
        # o modelo devolve pedacos com "▁" marcando o inicio de cada palavra
        traduzidas = [re.sub(r"\s+", " ", "".join(r.hypotheses[0]).replace("▁", " ")).strip() for r in res]

        saida = {}
        for d, l, k in mapa:
            linhas = saida.setdefault(d, {})
            linhas.setdefault(l, [])
            if k is not None:
                linhas[l].append(traduzidas[k])
        for d, texto in enumerate(lote):
            n = len(texto.split("\n"))
            linhas = saida.get(d, {})
            cache[texto] = "\n".join(" ".join(linhas.get(l, [])) for l in range(n))

        tmp = cache_arq + ".tmp"
        json.dump(cache, open(tmp, "w", encoding="utf-8"), ensure_ascii=False)
        os.replace(tmp, cache_arq)
        feito = i + len(lote)
        gasto = time.time() - inicio
        print("%d/%d (%.0f/min, falta ~%.0f min)" % (feito, len(faltam), feito / gasto * 60,
              (len(faltam) - feito) / (feito / gasto) / 60), flush=True)


if __name__ == "__main__":
    main()
