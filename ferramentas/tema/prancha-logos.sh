#!/bin/bash
# Monta a prancha comparativa das opcoes de logo sobre o fundo da tela inicial.
# Uso (no Windows): tr -d '\r' < ferramentas/tema/prancha-logos.sh | wsl bash
set -e
P="/mnt/d/Adube Sistemas/Console de Jogo/console-retro-os"
L="$P/ferramentas/previa/logos-arcadia"
F="$P/temas/arcadia/arte/fundo-inicio.png"
cd "$L"
for i in 1 2 3 4; do
  convert "opcao-$i.png" -trim +repage -bordercolor none -border 24 "opcao-$i.png"
  convert "$F" -resize 960x540 \
    \( "opcao-$i.png" -resize 780x340 \) -gravity center -geometry +0+10 -composite \
    -gravity northwest -fill '#FFFFFF' -stroke '#140A26' -strokewidth 3 -font DejaVu-Sans-Bold -pointsize 64 -annotate +28+16 "$i" \
    "celula-$i.png"
done
convert \( celula-1.png celula-2.png +append \) \( celula-3.png celula-4.png +append \) -append prancha.png
rm -f celula-*.png
ls -la "$L"
# Opcao escolhida pelo usuario em 05/12/2026: 1 (pixel 8-bit). Vai para o tema e para as telas de abertura/carregamento.
cp "$L/opcao-1.png" "$P/temas/arcadia/arte/logo-arcadia.png"
