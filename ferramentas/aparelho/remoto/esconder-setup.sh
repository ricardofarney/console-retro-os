#!/bin/sh
# Esconde o card "Setup" (ferramentas do EmuELEC, em ingles) da tela inicial.
# Volta pelo menu: Colecoes -> Sistemas exibidos. Faz backup antes.
if pidof retroarch >/dev/null 2>&1; then echo "ERRO: ha um jogo aberto."; exit 1; fi
ES_SET=$(readlink -f /storage/.config/emulationstation/es_settings.cfg)
BK="/storage/arcadia-backup-$(date +%Y%m%d-%H%M%S)"
mkdir -p "$BK" && cp -p "$ES_SET" "$BK/" || { echo "ERRO: backup falhou"; exit 1; }
echo "Backup em: $BK"
systemctl stop emustation
if grep -q 'name="HiddenSystems"' "$ES_SET"; then
  ATUAL=$(sed -n 's/.*name="HiddenSystems" value="\([^"]*\)".*/\1/p' "$ES_SET")
  case ";$ATUAL;" in
    *";setup;"*) NOVO="$ATUAL" ;;
    ";;") NOVO="setup" ;;
    *) NOVO="$ATUAL;setup" ;;
  esac
  sed -i "s|name=\"HiddenSystems\" value=\"[^\"]*\"|name=\"HiddenSystems\" value=\"$NOVO\"|" "$ES_SET"
else
  sed -i 's|</config>|\t<string name="HiddenSystems" value="setup" />\n</config>|' "$ES_SET"
fi
sync
grep 'HiddenSystems' "$ES_SET"
systemctl start emustation && echo "Interface reiniciada."
echo "=== FIM ==="
