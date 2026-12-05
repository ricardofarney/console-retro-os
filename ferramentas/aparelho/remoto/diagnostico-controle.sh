#!/bin/sh
# Diagnostico do controle no Arcadia (somente leitura). Roda no console via SSH.
echo "=== versao ==="; cat /etc/os-release 2>/dev/null | grep -E '^(NAME|VERSION)='
echo "=== controles (kernel) ==="; grep -E '^N: Name|^I: Bus' /proc/bus/input/devices
echo "=== retroarch: pasta de autoconfig e atalhos ==="
grep -E '^(joypad_autoconfig_dir|input_autodetect_enable|input_enable_hotkey|input_exit_emulator|menu_swap_ok_cancel|input_menu_toggle|quit_press_twice|input_reset|input_player1_select|input_player1_start)' /storage/.config/retroarch/retroarch.cfg
echo "=== /tmp/joypads ==="; ls -la /tmp/joypads 2>&1 | head -40
echo "=== /storage/joypads ==="; ls -la /storage/joypads 2>&1 | head -20
echo "=== autoconfig do Xbox 360 em uso ==="
for f in "/tmp/joypads/Xbox 360 Controller.cfg" "/storage/joypads/Xbox 360 Controller.cfg" "/etc/retroarch-joypad-autoconfig/Xbox 360 Controller.cfg"; do
  [ -f "$f" ] && { echo "--- $f"; cat "$f"; }
done
grep -l -r 'Xbox 360' /tmp/joypads /storage/joypads 2>/dev/null
echo "=== es_settings (botoes) ==="
for f in /storage/.config/emulationstation/es_settings.cfg /storage/.emulationstation/es_settings.cfg; do
  [ -f "$f" ] && { echo "--- $f"; grep -iE 'InvertButtons|GameOptionsAtNorth' "$f"; }
done
echo "=== es_input.cfg ==="
for f in /storage/.config/emulationstation/es_input.cfg /storage/.emulationstation/es_input.cfg; do
  [ -f "$f" ] && { echo "--- $f"; cat "$f"; }
done
echo "=== volume ==="; grep -E '^audio\.volume' /storage/.config/emuelec/configs/emuelec.conf 2>/dev/null; amixer 2>/dev/null | head -12
echo "=== FIM ==="
