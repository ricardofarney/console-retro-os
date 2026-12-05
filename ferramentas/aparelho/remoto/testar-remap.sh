#!/bin/sh
# Testa se o RetroArch carrega o remapeamento "pelas letras": abre um jogo de SNES e um de GBA
# sem video e sem audio (nada aparece na TV), por 6 segundos, e mostra as linhas do log.
if pidof retroarch >/dev/null 2>&1; then echo "ERRO: ha um jogo aberto."; exit 1; fi
cat > /tmp/arcadia-nulo.cfg <<'EOF'
video_driver = "null"
audio_driver = "null"
EOF
for par in "snes snes9x" "gba mgba" "nes nestopia" "gb gambatte"; do
  set -- $par
  ROM=$(find /storage/roms/$1 -maxdepth 1 -type f \( -iname '*.sfc' -o -iname '*.smc' -o -iname '*.gba' -o -iname '*.nes' -o -iname '*.gb' -o -iname '*.zip' \) 2>/dev/null | head -1)
  [ -z "$ROM" ] && { echo "$1: sem jogo para testar"; continue; }
  echo "== $1 ($2): $(basename "$ROM")"
  timeout 6 retroarch --verbose -L /tmp/cores/${2}_libretro.so --appendconfig /tmp/arcadia-nulo.cfg "$ROM" > /tmp/arcadia-teste-ra.log 2>&1
  grep -iE "remap|Autoconf|Xbox" /tmp/arcadia-teste-ra.log | head -6
done
rm -f /tmp/arcadia-nulo.cfg /tmp/arcadia-teste-ra.log
echo "=== FIM ==="
