#!/bin/sh
# Corrige o controle da caixa (lido como Xbox 360) e o volume no Arcadia. Faz backup antes.
#  - atalho (hotkey) = SELECT; Select+Start sai do jogo; tira o reset de Select+A
#  - menu: A (embaixo) confirma, B (direita) volta (InvertButtons)
#  - volume geral 80% e musica do menu desligada
if pidof retroarch >/dev/null 2>&1; then
  echo "ERRO: ha um jogo aberto. Saia do jogo (ou desligue e ligue o console) e rode de novo."; exit 1
fi
RA_CFG="/tmp/joypads/Xbox 360 Controller.cfg"
ES_INPUT=$(readlink -f /storage/.config/emulationstation/es_input.cfg)
ES_SET=$(readlink -f /storage/.config/emulationstation/es_settings.cfg)
EE_CONF=$(readlink -f /storage/.config/emuelec/configs/emuelec.conf)
for f in "$RA_CFG" "$ES_INPUT" "$ES_SET" "$EE_CONF"; do
  [ -f "$f" ] || { echo "ERRO: nao achei $f"; exit 1; }
done

BK="/storage/arcadia-backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BK" && cp -p "$RA_CFG" "$ES_INPUT" "$ES_SET" "$EE_CONF" "$BK/" || { echo "ERRO: backup falhou"; exit 1; }
echo "Backup em: $BK"; ls -la "$BK"

SERV=""
for s in emustation emulationstation; do systemctl is-active --quiet "$s" && SERV="$s"; done
echo "Servico da interface: ${SERV:-nao encontrado}"
[ -n "$SERV" ] && systemctl stop "$SERV"

# 1) RetroArch: hotkey no Select (6), sem reset por atalho
sed -i 's/^input_enable_hotkey_btn = .*/input_enable_hotkey_btn = "6"/; /^input_reset_btn/d' "$RA_CFG"

# 2) Interface: hotkey no Select nos dois nomes do controle
for nome in "Microsoft X-Box 360 pad" "Xbox 360 Controller"; do
  sed -i "/deviceName=\"$nome\"/,/<\/inputConfig>/ s/name=\"hotkeyenable\" type=\"button\" id=\"8\"/name=\"hotkeyenable\" type=\"button\" id=\"6\"/" "$ES_INPUT"
done

# 3) Interface: A confirma / B volta; musica do menu desligada
grep -q 'name="InvertButtons"' "$ES_SET" \
  && sed -i 's/<bool name="InvertButtons" value="[a-z]*"/<bool name="InvertButtons" value="true"/' "$ES_SET" \
  || sed -i 's|</config>|\t<bool name="InvertButtons" value="true" />\n</config>|' "$ES_SET"
grep -q 'name="audio.bgmusic"' "$ES_SET" \
  && sed -i 's/<bool name="audio.bgmusic" value="[a-z]*"/<bool name="audio.bgmusic" value="false"/' "$ES_SET" \
  || sed -i 's|</config>|\t<bool name="audio.bgmusic" value="false" />\n</config>|' "$ES_SET"

# 4) Volume geral 80%
grep -q '^audio.volume=' "$EE_CONF" && sed -i 's/^audio.volume=.*/audio.volume=80/' "$EE_CONF" || echo "audio.volume=80" >> "$EE_CONF"
amixer -q sset Master 80% 2>/dev/null

sync
echo "=== conferencia ==="
grep -E '^input_(enable_hotkey|exit_emulator|reset|menu_toggle|save_state|load_state)_btn' "$RA_CFG"
grep -A30 'deviceName="Microsoft X-Box 360 pad"' "$ES_INPUT" | grep -m1 hotkeyenable
grep -A30 'deviceName="Xbox 360 Controller"' "$ES_INPUT" | grep -m1 hotkeyenable
grep -E 'InvertButtons|audio.bgmusic' "$ES_SET"
grep '^audio.volume=' "$EE_CONF"
amixer sget Master 2>/dev/null | grep -m1 'Front Left:'
[ -n "$SERV" ] && systemctl start "$SERV" && echo "Interface reiniciada."
echo "=== FIM ==="
