#!/bin/sh
# Le os numeros dos botoes do controle (somente leitura). Roda no console via SSH.
JS=$(grep -A6 -E 'N: Name=".*(X-Box|Xbox).*"' /proc/bus/input/devices | grep -m1 -o 'js[0-9]*')
[ -z "$JS" ] && JS=js0
echo "Controle em /dev/input/$JS"
echo ""
echo ">>> AGORA, no controle, aperte UM de cada vez, devagar (1 segundo entre eles):"
echo ">>>   A, B, X, Y, L1, R1, L2, R2, SELECT, START, MODE"
echo ">>>   depois: seta CIMA, BAIXO, ESQUERDA, DIREITA"
echo ">>> Voce tem 45 segundos."
echo ""
PY=$(command -v python3 || command -v python)
if [ -z "$PY" ]; then echo "ERRO: sem python no console"; exit 1; fi
"$PY" - "/dev/input/$JS" <<'FIM'
import os, select, struct, sys, time
fd = os.open(sys.argv[1], os.O_RDONLY | os.O_NONBLOCK)
fim = time.time() + 45
ultimo = {}
while time.time() < fim:
    r, _, _ = select.select([fd], [], [], 0.5)
    if not r:
        continue
    try:
        dados = os.read(fd, 8 * 64)
    except BlockingIOError:
        continue
    for i in range(0, len(dados) - 7, 8):
        _t, valor, tipo, num = struct.unpack("<IhBB", dados[i:i + 8])
        if tipo & 0x80:          # estado inicial ao abrir: ignora
            continue
        if tipo == 1 and valor == 1:
            print("BOTAO %d apertado" % num, flush=True)
        elif tipo == 2:
            lim = 1 if valor > 20000 else (-1 if valor < -20000 else 0)
            if lim != ultimo.get(num, 0):
                ultimo[num] = lim
                if lim:
                    print("EIXO %d no %s" % (num, "maximo (+)" if lim > 0 else "minimo (-)"), flush=True)
FIM
echo "=== FIM ==="
