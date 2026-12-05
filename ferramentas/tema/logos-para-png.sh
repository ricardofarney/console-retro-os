#!/bin/bash
# Converte as logomarcas SVG (ferramentas-externas/logos-carbon, baixadas do tema Carbon) em PNG
# para o gerar-arte.ps1 montar os cards. Roda no Ubuntu do WSL (usa o convert/rsvg do ImageMagick).
# Uso (no Windows): wsl bash "/mnt/d/Adube Sistemas/Console de Jogo/console-retro-os/ferramentas/tema/logos-para-png.sh"
set -e
L="/mnt/d/Adube Sistemas/Console de Jogo/ferramentas-externas/logos-carbon"
mkdir -p "$L/png"
n=0
for f in "$L"/*.svg; do
  b=$(basename "$f" .svg)
  convert -background none -density 300 "$f" -trim +repage -resize 1100x340 "$L/png/$b.png"
  n=$((n+1))
done
echo "$n logos convertidos em $L/png"
