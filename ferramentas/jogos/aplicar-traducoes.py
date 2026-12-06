"""Aplica os patches de traducao (IPS, UPS, BPS) nas ROMs originais, no PC.

uso: python aplicar-traducoes.py <traducoes> <extraidas> <roms-original> <saida> [--gravar]
  <traducoes>     pasta com lista-baixadas.json (gerada na selecao/baixa)
  <extraidas>     pasta gerada por extrair-traducoes.py
  <roms-original> backup das ROMs do cartao (zip por jogo)
  <saida>         onde gravar "<jogo> [PT-BR].zip" (o original nao e tocado)
Sem --gravar so calcula e mostra o que faria.

IPS nao traz CRC da ROM de origem. Para saber se o patch espera cabecalho
(512 bytes no SNES, 16 no NES) o script testa os dois alinhamentos e usa:
  - bordas: o 1o e o ultimo byte de cada registro sempre diferem da ROM
    quando o alinhamento esta certo;
  - interior: bytes de folga dentro dos registros coincidem com a ROM;
  - confirmacao cruzada entre patches do mesmo pacote (o arquivo com nome
    do site costuma ser o mesmo patch sem cabecalho, com checksum corrigido).
UPS e BPS conferem o CRC de entrada e saida.
"""
import json, os, sys, zipfile, zlib, collections, hashlib

TRAD, EXTR, ROMS, SAIDA = sys.argv[1:5]
GRAVAR = '--gravar' in sys.argv


# ---------- formatos de patch ----------
def le_ips(p):
    if p[:5] != b'PATCH':
        raise ValueError('IPS sem cabecalho PATCH')
    i, recs, trunc = 5, [], None
    while True:
        if p[i:i + 3] == b'EOF':
            if len(p) - (i + 3) == 3:
                trunc = int.from_bytes(p[i + 3:i + 6], 'big')
            break
        off = int.from_bytes(p[i:i + 3], 'big'); i += 3
        n = int.from_bytes(p[i:i + 2], 'big'); i += 2
        if n == 0:
            rn = int.from_bytes(p[i:i + 2], 'big'); i += 2
            recs.append((off, bytes([p[i]]) * rn, True)); i += 1
        else:
            recs.append((off, p[i:i + n], False)); i += n
        if i > len(p):
            raise ValueError('IPS truncado')
    return recs, trunc


def aplica_ips(rom, recs, trunc):
    out = bytearray(rom)
    for off, dados, _ in recs:
        if off + len(dados) > len(out):
            out.extend(b'\0' * (off + len(dados) - len(out)))
        out[off:off + len(dados)] = dados
    if trunc is not None:
        del out[trunc:]
    return bytes(out)


def nota_ips(rom, recs):
    """(bordas_ruins, registros, fracao_interior_igual).
    Alinhamento certo: bordas sempre diferem da ROM (ruins ~0) e os bytes
    de folga dentro dos registros coincidem com a ROM (interior maior)."""
    ruins = total = iguais = n = 0
    for off, d, rle in recs:
        if rle or not d:
            continue
        total += 1
        if off + len(d) > len(rom):
            continue
        ruins += not ((rom[off] != d[0]) and (rom[off + len(d) - 1] != d[-1]))
        seg = rom[off:off + len(d)]
        iguais += sum(a == b for a, b in zip(seg, d)); n += len(d)
    return ruins, total, (iguais / n if n else 0.0)


def parecidos(a, b, tol=64):
    if abs(len(a) - len(b)) > tol:
        return False
    dif = abs(len(a) - len(b))
    for x, y in zip(a, b):
        if x != y:
            dif += 1
            if dif > tol:
                return False
    return True


def vlv(p, i):
    r, s = 0, 1
    while True:
        x = p[i]; i += 1
        r += (x & 0x7f) * s
        if x & 0x80:
            return r, i
        s <<= 7
        r += s


def aplica_ups(rom, p):
    if p[:4] != b'UPS1':
        raise ValueError('nao e UPS')
    i = 4
    tin, i = vlv(p, i); tout, i = vlv(p, i)
    crc_in, crc_out = int.from_bytes(p[-12:-8], 'little'), int.from_bytes(p[-8:-4], 'little')
    if zlib.crc32(rom) != crc_in:
        return None
    out = bytearray(rom[:tout]) + bytearray(max(0, tout - len(rom)))
    pos, fim = 0, len(p) - 12
    while i < fim:
        d, i = vlv(p, i); pos += d
        while True:
            x = p[i]; i += 1
            if x == 0:
                pos += 1
                break
            if pos < tout:
                out[pos] ^= x
            pos += 1
    if zlib.crc32(out) != crc_out:
        raise ValueError('UPS: CRC de saida nao confere')
    return bytes(out)


def aplica_bps(rom, p):
    if p[:4] != b'BPS1':
        raise ValueError('nao e BPS')
    i = 4
    tin, i = vlv(p, i); tout, i = vlv(p, i); tmeta, i = vlv(p, i); i += tmeta
    crc_in, crc_out = int.from_bytes(p[-12:-8], 'little'), int.from_bytes(p[-8:-4], 'little')
    if zlib.crc32(rom) != crc_in:
        return None
    out = bytearray(tout)
    op = srel = trel = 0
    fim = len(p) - 12
    while i < fim:
        d, i = vlv(p, i)
        acao, n = d & 3, (d >> 2) + 1
        if acao == 0:
            out[op:op + n] = rom[op:op + n]; op += n
        elif acao == 1:
            out[op:op + n] = p[i:i + n]; i += n; op += n
        else:
            d2, i = vlv(p, i)
            desl = (-1 if d2 & 1 else 1) * (d2 >> 1)
            if acao == 2:
                srel += desl
                out[op:op + n] = rom[srel:srel + n]; srel += n; op += n
            else:
                trel += desl
                for _ in range(n):
                    out[op] = out[trel]; op += 1; trel += 1
    if zlib.crc32(out) != crc_out:
        raise ValueError('BPS: CRC de saida nao confere')
    return bytes(out)


# ---------- cabecalhos ----------
def variantes(rom, sistema):
    """(nome, dados, como_voltar) - formas da ROM a testar"""
    v = [('como-esta', rom, lambda o: o)]
    if sistema.startswith(('snes', 'sfc', 'satellaview', 'sufami')):
        if len(rom) % 1024 == 512:
            v.append(('sem-cabecalho', rom[512:], lambda o: rom[:512] + o))
        else:
            v.append(('com-cabecalho', bytes(512) + rom, lambda o: o[512:]))
    elif sistema.startswith(('nes', 'famicom')):
        if rom[:4] == b'NES\x1a':
            v.append(('sem-cabecalho', rom[16:], lambda o: rom[:16] + o))
    return v


def le_rom(caminho_zip):
    with zipfile.ZipFile(caminho_zip) as z:
        info = max(z.infolist(), key=lambda x: x.file_size)
        return info.filename, z.read(info)


# ---------- escolhas manuais (pacotes com varias versoes) ----------
PREFERIDO = {
    'snes/Seiken Densetsu 3 (Japan).zip': 'beta5',
    'famicom/Batman - Return of the Joker (USA).zip': 'Batman 2 (U-BR) - V.1.1.ips',
    'famicom/Batman - The Video Game (USA).zip': 'Batman (U-BR) - V.1.2.ips',
    'famicom/Battletoads (USA).zip': 'Nomes originais/bonus patch/Battletoads (U-BR) - Com Bugfixes',
    'nes/James Bond Jr (USA).zip': 'James Bond Jr (U-BR) - V.1.0.ips',
    'famicom/Mitsume ga Tooru (Japan).zip': 'patch extra para a ROM japonesa',
    'nesh/Ninjaga3.zip': 'Apenas Tradu',
    'megadrive/Chakan (USA, Europe).zip': 'Chakabin',
    'megadrive/Chuck Rock (USA).zip': '[c][!]',
    'megadrive/Thunder Force III (Japan, USA).zip': 'OdinGames',
    'mastersystem/Alex Kidd in Miracle World (USA, Europe) (Rev 1).zip': 'Nomes Americanos',
    'mastersystem/Kenseiden (USA, Europe).zip': 'Kenseiden (U-BR) - V.1.4',
    'mastersystem/Out Run Europa (Europe).zip': 'sem cabe',
    'mastersystem/R-Type (World).zip': 'V-2 A-1999',
    'pcengine/Neutopia (USA).zip': 'NoHeader',
    'gba/Mega Man Zero 3 (USA).zip': 'Mmz3U11',
    'gba/Mortal Kombat - Deadly Alliance (USA) (En,Fr,De,Es,It).zip': '(U)_v1.5',
    'gba/Pokemon - FireRed Version (USA).zip': 'Sem dia e noite',
    'gba/Super Mario Advance 2 - Super Mario World (USA, Australia).zip': '[Recomendado]',
    'gamegear/Sylvan Tale (Japan).zip': '(J) [!] [T-BR]',
    'msx/Knightmare III - Shalom (Japan).zip': 'shalomp2',
    'msx2/Metal Gear 2 - Solid Snake (Japan).zip': 'MetalGear2(J)',
    'msx/Nemesis 2 (Japan, Europe).zip': 'nemesis2.ips',
    'snes/Final Fantasy III (USA) (Rev 1).zip': 'ff6_us_1.11',
    'snes/EarthBound (USA).zip': 'ebbr[!]',
    'snesh/Translated/Sailor Moon R (J) [T+Eng1.00_FuSoYa].zip': '[T+Eng1.00_FuSoYa] [I-BR',
    'snes/Shin Kidou Senki Gundam W - Endless Duel (Japan).zip': 'JAP-BR',
    'snes/Mickey Mania - The Timeless Adventures of Mickey Mouse (USA).zip': '[I-BR',
    'snes/Ninja Gaiden Trilogy (USA).zip': '[I-BR',
    'snes/Super Castlevania IV (USA).zip': '[I-PT',
}
# alinhamento decidido a mao (empates): Joe & Mac 2 grava o checksum certo so como esta;
# Lufia com cabecalho escreveria texto por cima do cabecalho interno; Time Lord e NES com iNES.
VARIANTE = {
    'snes/Joe & Mac 2 - Lost in the Tropics (USA).zip': 'como-esta',
    'snes/Lufia & the Fortress of Doom (USA).zip': 'como-esta',
    'nesh/Time.Lord(U).zip': 'como-esta',
}
SEQUENCIA = {
    'gamegear/Lunar - Sanposuru Gakuen (Japan).zip': ['LunarJaptoEng.ips', 'LunarEngtoPort.ips'],
}

# ---------- principal ----------
sel = json.load(open(os.path.join(TRAD, 'lista-baixadas.json'), encoding='utf-8'))
res = collections.Counter()
relatorio = []
for idx, r in enumerate(sel):
    if r.get('extracao') != 'ok':
        continue
    sistema = r['jogo_na_base'].split('/')[0]
    zrom = os.path.join(ROMS, r['jogo_na_base'])
    if not os.path.isfile(zrom):
        r['aplicacao'] = 'rom-nao-encontrada'; res[r['aplicacao']] += 1; continue
    nome_rom, rom = le_rom(zrom)
    candidatos = []   # (nota, patch, variante, saida)
    erros = []
    for pn in r['patches']:
        caminho = os.path.join(EXTR, r['pasta_extraida'], pn)
        p = open(caminho, 'rb').read()
        ext = os.path.splitext(pn)[1].lower()
        try:
            for vn, dados, volta in variantes(rom, sistema):
                if ext == '.ips':
                    recs, trunc = le_ips(p)
                    nota = nota_ips(dados, recs)
                    candidatos.append((nota, pn, vn, volta(aplica_ips(dados, recs, trunc))))
                elif ext == '.ups':
                    o = aplica_ups(dados, p)
                    if o is not None:
                        candidatos.append(('verificado', pn, vn, volta(o)))
                elif ext == '.bps':
                    o = aplica_bps(dados, p)
                    if o is not None:
                        candidatos.append(('verificado', pn, vn, volta(o)))
                else:
                    erros.append(pn + ': formato ' + ext + ' nao suportado')
                    break
        except Exception as e:
            erros.append(pn + ': ' + str(e))
    if not candidatos:
        r['aplicacao'] = 'falhou: ' + '; '.join(erros)[:200]; res['falhou'] += 1; continue
    # ---- escolha ----
    # forca de cada (patch, variante)
    por_patch = collections.defaultdict(list)
    for c in candidatos:
        por_patch[c[1]].append(c)
    no = {}   # (patch, variante) -> (forte?, desc, saida)
    melhor_var = {}
    for pn, cs in por_patch.items():
        if cs[0][0] == 'verificado':
            no[(pn, cs[0][2])] = (True, 'CRC conferido', cs[0][3]); melhor_var[pn] = cs[0][2]; continue
        cs.sort(key=lambda c: (c[0][0], -c[0][2], c[2] != 'como-esta'))
        b = cs[0]; r1, tot, i1 = b[0]
        if i1 >= 0.5:
            forte = True                       # patch de bloco: so casa no alinhamento certo
        elif tot and r1 / tot > 0.1:
            forte = False
        elif len(cs) == 1:
            forte = True
        else:
            r2, _, i2 = cs[1][0]
            forte = r2 >= 3 * r1 + 3 or (r2 > r1 and i1 >= i2) or (r2 == r1 and i1 >= 2 * i2 + 0.02)
            if not forte and sistema.startswith(('nes', 'famicom')) and b[2] == 'como-esta' and r1 == 0:
                forte = True                   # NES: patches quase sempre sao para ROM com cabecalho iNES
        melhor_var[pn] = b[2]
        for c in cs:
            no[(pn, c[2])] = (forte if c is b else False, '%s ruins=%d/%d int=%.3f' % (c[2], c[0][0], c[0][1], c[0][2]), c[3])
    # confirmacao cruzada: saidas quase iguais de patches diferentes
    confirmados = {}
    chaves = list(no)
    for i in range(len(chaves)):
        for j in range(i + 1, len(chaves)):
            a, b = chaves[i], chaves[j]
            if a[0] != b[0] and parecidos(no[a][2], no[b][2]):
                confirmados[a[0]] = a; confirmados[b[0]] = b
    pref = PREFERIDO.get(r['jogo_na_base'])
    seq = SEQUENCIA.get(r['jogo_na_base'])
    if seq:
        out = rom
        for pn in seq:
            recs, trunc = le_ips(open(os.path.join(EXTR, r['pasta_extraida'], pn), 'rb').read())
            out = aplica_ips(out, recs, trunc)
        escolha = (' + '.join(seq), 'como-esta', out); estado = 'ok-sequencia'
    elif r['jogo_na_base'] in VARIANTE:
        pn = next(iter(por_patch))
        k = (pn, VARIANTE[r['jogo_na_base']]); estado = 'ok-escolhido'
        escolha = (k[0], k[1], no[k][2])
    else:
        if pref:
            pn = next(p for p in por_patch if pref in p)
            k = confirmados.get(pn, (pn, melhor_var[pn]))
            estado = 'ok-escolhido' if (k in confirmados.values() or no[k][0]) else 'conferir'
        elif confirmados:
            # prefere o arquivo com nome do site (checksum corrigido)
            k = sorted(confirmados.values(), key=lambda k: (not ('[I-' in k[0] or '[T-' in k[0]), k[0]))[0]
            estado = 'ok-confirmado'
        else:
            fortes = [(pn, melhor_var[pn]) for pn in por_patch if no[(pn, melhor_var[pn])][0]]
            saidas = []
            for k in fortes:
                if not any(parecidos(no[k][2], no[x][2]) for x in saidas):
                    saidas.append(k)
            if len(saidas) == 1:
                k = saidas[0]; estado = 'ok'
            else:
                k = (next(iter(por_patch)), melhor_var[next(iter(por_patch))]) if not saidas else saidas[0]
                estado = 'conferir'
        escolha = (k[0], k[1], no[k][2])
    r['patch_escolhido'] = escolha[0]
    r['variante'] = escolha[1]
    r['aplicacao'] = estado
    res[estado] += 1
    r['_cands'] = sorted((k[0][:70], k[1], v[0], v[1]) for k, v in no.items())
    base, ext_rom = os.path.splitext(os.path.basename(nome_rom))
    nome_saida = base + ' [PT-BR]'
    r['rom_traduzida'] = sistema.split('/')[0] + '/' + nome_saida + '.zip'
    relatorio.append((r['aplicacao'], escolha[1], r['jogo_na_base'], escolha[0]))
    if GRAVAR and r['aplicacao'].startswith('ok'):
        d = os.path.join(SAIDA, sistema)
        os.makedirs(d, exist_ok=True)
        with zipfile.ZipFile(os.path.join(d, nome_saida + '.zip'), 'w', zipfile.ZIP_DEFLATED) as z:
            z.writestr(nome_saida + ext_rom, escolha[2])

print(dict(res))
print('variantes:', collections.Counter(x[1] for x in relatorio))
print('--- conferir ---')
for r in sel:
    if r.get('aplicacao') == 'conferir':
        print('*', r['jogo_na_base'])
        for c in r['_cands']:
            print('     ', c)
for r in sel:
    if str(r.get('aplicacao', '')).startswith(('falhou', 'rom-nao')):
        print('FALHA', r['jogo_na_base'], '|', r['aplicacao'][:150])

for r in sel:
    r.pop('_cands', None)
if GRAVAR:
    json.dump(sel, open(os.path.join(TRAD, 'lista-baixadas.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
