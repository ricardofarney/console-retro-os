# -*- coding: utf-8 -*-
"""Arcadia: deixa as listas de jogos (gamelist.xml) em portugues.

- Generos: traduz os textos em ingles do cartao original (ex.: "Shoot'em Up / Vertical-Shoot'em Up"
  vira "Tiro em nave / Vertical"). Quando o termo existe na tabela de generos do ES
  (resources/genres.xml), usa o nome em portugues dela, para ficar igual ao resto da tela.
- Datas: converte "MM/DD/AAAA" (formato do cartao, que o ES le errado e mostra "2090")
  para o formato do ES "AAAAMMDDT000000".
- Descricoes: se for passado um cache de traducoes (JSON {texto_ingles: texto_pt}), troca a <desc>.

Uso: python traduzir-gamelists.py <pasta_originais> <pasta_saida> <genres.xml> [cache_descricoes.json]
Cada pasta tem <sistema>/gamelist.xml. Os originais nao sao alterados.
"""
import html
import json
import os
import re
import sys

TERMOS = {
    "Platform": "Plataforma", "Sports": "Esporte", "Shoot'em Up": "Tiro em nave", "Shoot'em up": "Tiro em nave",
    "Action": "Ação", "Shooter": "Tiro", "Fighting": "Luta", "Adventure": "Aventura",
    "Role Playing Game": "RPG", "Role playing games": "RPG", "Puzzle": "Quebra-cabeças",
    "Racing, Driving": "Corrida", "Racing": "Corrida", "Driving": "Direção", "Strategy": "Estratégia",
    "Vertical": "Vertical", "Beat'em Up": "Briga de rua", "Horizontal": "Horizontal", "Labyrinth": "Labirinto",
    "Versus": "Versus", "Shooter Scrolling": "Tiro com rolagem", "Run & Jump": "Corre e pula",
    "Football (Soccer)": "Futebol", "Asiatic board game": "Tabuleiro asiático", "Baseball": "Beisebol",
    "Simulation": "Simulação", "Run and Gun": "Corre e atira", "Space Invaders Like": "Estilo Space Invaders",
    "Fighter Scrolling": "Briga com rolagem", "Various": "Diversos", "Compilation": "Compilação",
    "Casino": "Cassino", "Golf": "Golfe", "Fall": "Peças caindo", "Mahjong": "Mahjong", "2.5D": "2.5D",
    "Basketball": "Basquete", "Educational": "Educativo", "Board game": "Tabuleiro", "Text": "Texto",
    "Football (American)": "Futebol americano", "Lightgun Shooter": "Tiro com pistola", "Quiz": "Perguntas",
    "Multisports": "Vários esportes", "Breakout games": "Quebra-blocos", "Pinball": "Pinball",
    "Run & Jump Scrolling": "Corre e pula com rolagem", "Tennis": "Tênis", "Boxing": "Boxe",
    "TPV": "Terceira pessoa", "Adults": "Adulto", "2D": "2D", "Racing TPV": "Corrida em terceira pessoa",
    "Plane": "Avião", "FPV": "Primeira pessoa", "Hockey": "Hóquei", "Wrestling": "Luta livre",
    "Throw": "Arremesso", "Pool": "Sinuca", "Hunting and Fishing": "Caça e pesca",
    "Sports with animals": "Esporte com animais", "Sports with Animals": "Esporte com animais",
    "Playing cards": "Cartas", "Horse racing": "Corrida de cavalos", "Horses race": "Corrida de cavalos",
    "Japanese": "Japonês", "Cards": "Cartas", "Fishing": "Pesca", "Shougi": "Shogi", "Volleyball": "Vôlei",
    "Action RPG": "RPG de ação", "Casual Game": "Casual", "Skiing": "Esqui", "Bowling": "Boliche",
    "Motorcycle": "Moto", "Motorcycle race TPV": "Corrida de moto em terceira pessoa",
    "Motorcycle race FPV": "Corrida de moto em primeira pessoa", "Tactical RPG": "RPG tático",
    "Vehicle": "Veículo", "Slot machine": "Caça-níquel", "Graphic": "Gráfico", "Thinking": "Raciocínio",
    "Equalize": "Igualar", "Build And Management": "Construção e gestão", "Point and Click": "Apontar e clicar",
    "Japanese RPG": "RPG japonês", "Shooter Small": "Tiro", "Dodgeball": "Queimada",
    "Music and Dancing": "Música e dança", "Music and Dance": "Música e dança", "Skateboard": "Skate",
    "Running trails": "Trilhas", "Cycling": "Ciclismo", "Racing FPV": "Corrida em primeira pessoa", "Go": "Go",
    "Diagonal": "Diagonal", "English": "Inglês", "Dungeon Crawler RPG": "RPG de masmorra",
    "Climbing": "Escalada", "Glide": "Planar", "Vs Co-op": "Versus cooperativo", "Life": "Vida",
    "Rugby": "Rúgbi", "Rhythm": "Ritmo", "Hanafuda": "Hanafuda", "Sumo": "Sumô", "Swimming": "Natação",
    "Missile Command Like": "Estilo Missile Command", "Utilities": "Utilitários", "Hunting": "Caça",
    "Survival Horror": "Terror de sobrevivência", "Water": "Aquático", "Visual Novel": "Romance visual",
    "Shuffleboard": "Shuffleboard", "Fight": "Luta", "Boat": "Barco", "Top view": "Visão de cima",
    "SciFi": "Ficção científica", "Othello": "Othello", "Darts": "Dardos", "Game": "Jogo",
    "Table tennis": "Tênis de mesa", "Electro- Mechanical": "Eletromecânico", "Renju": "Renju", "3D": "3D",
    "System": "Sistema", "Extreme": "Radical", "Party": "Festa", "Based RPG": "RPG",
    "Arm wrestling": "Queda de braço", "Pachinko": "Pachinko", "Spanish": "Espanhol", "Korean": "Coreano",
    "Fitness": "Exercício", "Handball": "Handebol", "Roulette": "Roleta", "Skydiving": "Paraquedismo",
    "Demo": "Demonstração", "Hang Gliding": "Asa-delta", "Race": "Corrida", "Interactive Movie": "Filme interativo",
    "Soccer": "Futebol", "RealTime 3D": "3D em tempo real", "Lottery": "Loteria", "Music English": "Música (inglês)",
}

desconhecidos = {}


def tabela_pt(caminho):
    """nom_en (maiusculas) -> nom_pt da tabela de generos do ES."""
    t = open(caminho, encoding="utf-8-sig").read()
    m = {}
    for g in re.findall(r"<genre>(.*?)</genre>", t, re.S):
        en = re.search(r"<nom_en>(.*?)</nom_en>", g)
        pt = re.search(r"<nom_pt>(.*?)</nom_pt>", g)
        if en and pt:
            m[html.unescape(en.group(1)).upper()] = html.unescape(pt.group(1))
    return m


def partes(g):
    out = []
    for p in g.split(" / "):
        for q in re.split(r"-(?=[A-Z0-9])", p):
            q = q.strip()
            if q and q not in out:
                out.append(q)
    return out


def traduz_termo(t, tabela):
    # tabela do ES primeiro, menos quando o "portugues" dela continua igual ao ingles (ex.: Shoot'em Up)
    if t.upper() in tabela and (tabela[t.upper()].upper() != t.upper() or t not in TERMOS):
        return tabela[t.upper()]
    if t in TERMOS:
        return TERMOS[t]
    if ", " in t:  # ex.: "Vehicle, TPV"
        return ", ".join(traduz_termo(x, tabela) for x in t.split(", "))
    desconhecidos[t] = desconhecidos.get(t, 0) + 1
    return t


def traduz_genero(texto, tabela):
    g = html.unescape(texto)
    pts = []
    for p in partes(g):
        x = traduz_termo(p, tabela)
        if x not in pts:
            pts.append(x)
    return html.escape(" / ".join(pts), quote=False)


def data_es(m):
    mes, dia, ano = m.group(1), m.group(2), m.group(3)
    return "<releasedate>%s%s%sT000000</releasedate>" % (ano, mes, dia)


def main():
    orig, saida, generos = sys.argv[1:4]
    cache = {}
    if len(sys.argv) > 4:
        cache = json.load(open(sys.argv[4], encoding="utf-8"))
    tabela = tabela_pt(generos)
    cont = {"generos": 0, "datas": 0, "descricoes": 0}
    for sistema in sorted(os.listdir(orig)):
        arq = os.path.join(orig, sistema, "gamelist.xml")
        if not os.path.isfile(arq):
            continue
        texto = open(arq, encoding="utf-8", newline="").read()

        def gen(m):
            cont["generos"] += 1
            return "<genre>" + traduz_genero(m.group(1), tabela) + "</genre>"

        texto = re.sub(r"<genre>([^<]+)</genre>", gen, texto)
        texto, n = re.subn(r"<releasedate>(\d\d)/(\d\d)/(\d{4})</releasedate>", data_es, texto)
        cont["datas"] += n

        if cache:
            def desc(m):
                pt = cache.get(html.unescape(m.group(1)))
                if not pt:
                    return m.group(0)
                cont["descricoes"] += 1
                return "<desc>" + html.escape(pt, quote=False) + "</desc>"

            texto = re.sub(r"<desc>([^<]*)</desc>", desc, texto)

        os.makedirs(os.path.join(saida, sistema), exist_ok=True)
        open(os.path.join(saida, sistema, "gamelist.xml"), "w", encoding="utf-8", newline="").write(texto)
    print("trocados:", cont)
    if desconhecidos:
        print("termos sem traducao:", desconhecidos)


if __name__ == "__main__":
    main()
