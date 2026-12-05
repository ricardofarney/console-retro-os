# SPDX-License-Identifier: GPL-2.0-or-later
# Arcádia — tema do EmulationStation (estilo "colorido por console", ver docs/DESIGN.md)
# Fonte: pasta temas/arcadia deste repositório (sem download).

PKG_NAME="es-theme-arcadia"
PKG_VERSION="0.3"
PKG_REV="1"
PKG_ARCH="any"
PKG_LICENSE="GPL-2.0-or-later"
PKG_SITE="https://github.com/ricardofarney/console-retro-os"
PKG_URL=""
PKG_DEPENDS_TARGET="toolchain"
PKG_SECTION="emuelec"
PKG_SHORTDESC="Arcádia: tema do EmulationStation em português, colorido por console"
PKG_TOOLCHAIN="manual"
# recompila o pacote sempre que algo em temas/arcadia mudar
PKG_NEED_UNPACK="${ROOT}/temas/arcadia"

makeinstall_target() {
  mkdir -p ${INSTALL}/usr/config/emulationstation/themes/arcadia
  cp -r ${ROOT}/temas/arcadia/* ${INSTALL}/usr/config/emulationstation/themes/arcadia/
  rm -f ${INSTALL}/usr/config/emulationstation/themes/arcadia/LEIA-ME.md

  # Fundo da tela inicial: imagem escolhida pelo usuario, fica SO LOCAL (fora do Git, decisao de 05/12/2026).
  # Entra na imagem quando existe na pasta do projeto; sem ele, o tema usa o fundo escuro de reserva.
  FUNDO_LOCAL="/mnt/d/Adube Sistemas/Console de Jogo/console-retro-os/temas/arcadia/arte/fundo-inicio.png"
  if [ -f "${FUNDO_LOCAL}" ]; then
    cp "${FUNDO_LOCAL}" ${INSTALL}/usr/config/emulationstation/themes/arcadia/arte/
  else
    echo "AVISO: fundo-inicio.png local nao encontrado; a tela inicial usa o fundo escuro de reserva"
  fi
}
