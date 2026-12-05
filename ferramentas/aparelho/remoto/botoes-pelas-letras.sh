#!/bin/sh
# Botoes "pelas letras" nos consoles Nintendo (SNES, NES, GB, GBC, GBA):
# o A impresso no controle vira o A do jogo, B vira B, X vira X, Y vira Y.
# Usa remapeamento por nucleo do RetroArch (so os nucleos Nintendo; Mega Drive, PS1 etc. nao mudam).
# Formato: input_playerN_btn_<botao fisico> = "<botao que o jogo recebe>" (ids RetroPad: B=0 Y=1 A=8 X=9)
if pidof retroarch >/dev/null 2>&1; then
  echo "ERRO: ha um jogo aberto. Saia do jogo e rode de novo."; exit 1
fi
RM=/storage/.config/retroarch/config/remappings
BK="/storage/arcadia-backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BK" && cp -a "$RM" "$BK/" || { echo "ERRO: backup falhou"; exit 1; }
echo "Backup da pasta de remapeamentos em: $BK"

for n in "Snes9x" "Snes9x 2010" "Snes9x 2002" "Snes9x 2005 Plus" "Mesen-S" "Beetle Supafaust" \
         "Nestopia" "FCEUmm" "FCEUmm_mod" "Mesen" \
         "Gambatte" "Gearboy" "SameBoy" "TGB Dual" "mGBA" "VBA-M" "VBA Next" "gpSP"; do
  mkdir -p "$RM/$n"
  : > "$RM/$n/$n.rmp"
  for p in 1 2 3 4 5; do
    printf 'input_player%s_btn_a = "0"\ninput_player%s_btn_b = "8"\ninput_player%s_btn_x = "1"\ninput_player%s_btn_y = "9"\n' $p $p $p $p >> "$RM/$n/$n.rmp"
  done
done
sync
echo "=== conferencia ==="
ls "$RM"
echo "--- Snes9x.rmp (jogador 1) ---"
head -4 "$RM/Snes9x/Snes9x.rmp"
grep -E '^(auto_remaps_enable|input_remap_binds_enable|input_remapping_directory)' /storage/.config/retroarch/retroarch.cfg
echo "=== FIM ==="
