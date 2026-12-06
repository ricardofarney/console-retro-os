"""Extrai os pacotes de traducao (zip, 7z, rar nao-solido) com o tar do Windows,
cada um numa pasta numerada, e anota os patches achados em lista-baixadas.json.

uso: python extrair-traducoes.py <traducoes> <pasta-nova-de-saida>
"""
import json, os, sys, subprocess, collections

D = sys.argv[1]          # pasta das traducoes baixadas
SAIDA = sys.argv[2]      # pasta nova para as extraidas
TAR = r'C:\Windows\System32\tar.exe'
EXT_PATCH = ('.ips', '.bps', '.ups', '.xdelta', '.xdelta3', '.vcdiff', '.ppf', '.aps', '.dif', '.ebp', '.rup')

sel = json.load(open(os.path.join(D, 'lista-baixadas.json'), encoding='utf-8'))
res = collections.Counter()
formatos = collections.Counter()
for i, r in enumerate(sel):
    if not r['estado'].startswith('ok-'):
        continue
    arq = os.path.join(D, r['arquivo'])
    base = os.path.splitext(os.path.basename(arq))[0].strip()
    dest = os.path.join(SAIDA, r['console'], '%03d' % i)
    os.makedirs(dest, exist_ok=True)
    p = subprocess.run([TAR, '-xf', arq, '-C', dest], capture_output=True)
    patches = []
    for raiz, _, fs in os.walk(dest):
        for f in fs:
            if f.lower().endswith(EXT_PATCH):
                patches.append(os.path.relpath(os.path.join(raiz, f), dest))
    r['pasta_extraida'] = os.path.relpath(dest, SAIDA).replace('\\', '/')
    r['patches'] = [x.replace('\\', '/') for x in patches]
    if p.returncode != 0 and not patches:
        r['extracao'] = 'erro: ' + p.stderr.decode('utf-8', 'replace')[:200]
        res['erro'] += 1
    elif not patches:
        r['extracao'] = 'sem-patch'
        res['sem-patch'] += 1
    else:
        r['extracao'] = 'ok'
        res['ok'] += 1
        for x in patches:
            formatos[os.path.splitext(x)[1].lower()] += 1
json.dump(sel, open(os.path.join(D, 'lista-baixadas.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
print('extracao:', dict(res))
print('formatos:', dict(formatos))
for r in sel:
    if r.get('extracao', 'ok') != 'ok':
        print(' ', r['extracao'][:60], '|', r['arquivo'])
