#!/bin/sh
# Testa um EmulationStation novo no aparelho SEM gravar no sistema (squashfs, so leitura):
# o binario fica em /storage/arcadia-es/ e entra por "mount --bind" -> reiniciar o aparelho volta ao original.
# A traducao (.mo) fica em /storage (gravavel) e e trocada com backup.
# Antes, copiar para /storage/arcadia-es/: emulationstation e emulationstation2.mo (pt_BR).
# Uso: sh testar-es-novo.sh          (instala para teste)
#      sh testar-es-novo.sh voltar   (desfaz: binario original e .mo do backup mais recente)
NOVO=/storage/arcadia-es
MO=/storage/.config/emuelec/configs/locale/pt_BR/LC_MESSAGES/emulationstation2.mo
if pidof retroarch >/dev/null 2>&1; then echo "ERRO: ha um jogo aberto."; exit 1; fi

if [ "$1" = "voltar" ]; then
  systemctl stop emustation
  umount /usr/bin/emulationstation 2>/dev/null && echo "Binario original de volta."
  BK=$(ls -d /storage/arcadia-backup-*-es-novo 2>/dev/null | tail -1)
  [ -n "$BK" ] && cp -p "$BK/emulationstation2.mo" "$MO" && echo "Traducao restaurada de $BK"
  sync; systemctl start emustation; echo "=== FIM ==="; exit 0
fi

chmod +x "$NOVO/emulationstation" 2>/dev/null
[ -x "$NOVO/emulationstation" ] || { echo "ERRO: falta $NOVO/emulationstation"; exit 1; }
BK="/storage/arcadia-backup-$(date +%Y%m%d-%H%M%S)-es-novo"
mkdir -p "$BK" && cp -p "$MO" "$BK/" && cp -p "$(readlink -f /storage/.config/emulationstation/es_settings.cfg)" "$BK/" || { echo "ERRO: backup falhou"; exit 1; }
echo "Backup em: $BK"
systemctl stop emustation
mountpoint -q /usr/bin/emulationstation 2>/dev/null || grep -q " /usr/bin/emulationstation " /proc/mounts && umount /usr/bin/emulationstation
mount --bind "$NOVO/emulationstation" /usr/bin/emulationstation || { echo "ERRO: mount falhou"; systemctl start emustation; exit 1; }
[ -f "$NOVO/emulationstation2.mo" ] && cp "$NOVO/emulationstation2.mo" "$MO"
sync
md5sum /usr/bin/emulationstation "$NOVO/emulationstation"
systemctl start emustation && echo "Interface reiniciada com o ES novo (temporario ate reiniciar o aparelho)."
echo "=== FIM ==="
