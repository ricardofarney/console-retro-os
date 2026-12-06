# Funções novas do Arcádia (EmulationStation)

Fork: <https://github.com/ricardofarney/arcadia-emulationstation> — branch **`arcadia`**, criada a partir do commit `3de652c6` (o mesmo que o EmuELEC usava). Cópia local: `D:\Adube Sistemas\Console de Jogo\arcadia-emulationstation`.

O build da imagem usa o fork: [packages/sx05re/emuelec-emulationstation/package.mk](../packages/sx05re/emuelec-emulationstation/package.mk) (`PKG_SITE` = fork, `PKG_GIT_CLONE_BRANCH="arcadia"`, `PKG_VERSION` = commit). Ao mudar o fork: commit + push na branch `arcadia` e atualizar `PKG_VERSION` com o novo commit.

Implementado em 14/11/2026 (horário de Brasília), commit `0c64beb` do fork.

## 1. Favoritar consoles (botão Y na tela inicial)

| Item | Como funciona |
|---|---|
| Marcar/desmarcar | **segurar o Y** (do EmulationStation; no controle da caixa é o X impresso, à esquerda) na tela inicial; aparece o aviso "★ <console> ADICIONADO AOS CONSOLES FAVORITOS" (ou REMOVIDO). Desde 06/12/2026 (commit `4929342`) só segurando: o toque curto abre a busca e não muda nada, para um toque sem querer não desfavoritar (pedido do usuário). Legenda "FAVORITAR CONSOLE (SEGURE)" |
| Busca | continua disponível **segurando o Y** |
| Onde fica salvo | `FavoriteSystems` (lista separada por vírgula) no `es_settings.cfg` da área do usuário (`/storage/.config/emulationstation/`) — **sobrevive a atualizações** e entra no backup do `arcadia-dados.sh` |
| Ordem da tela inicial | consoles favoritos → "Continuar jogando" → "Favoritos" (jogos) → demais consoles e coleções |
| No tema | propriedade nova `{system:favorite}` mostra a ★ no card do console |
| Desligar a função | `ArcadiaFavoriteSystems=false` no `es_settings.cfg` (Y volta a ser só a busca) |

Arquivos: `es-app/src/SystemData.{h,cpp}` (`isFavoriteSystem`, `toggleFavoriteSystem`, `applyArcadiaSystemOrder`, propriedade `favorite`), `es-app/src/CollectionSystemManager.cpp` (aplica a ordem ao montar a lista), `es-app/src/views/SystemView.{h,cpp}` (botão Y e rodapé "FAVORITAR CONSOLE"), `es-core/src/Settings.cpp` (padrões).

Limite: a grade usa cards do mesmo tamanho; os favoritos ficam **primeiro e com ★**, mas não maiores (o EmulationStation não permite tamanhos diferentes na mesma grade).

## 2. "Continuar de onde parei / Começar do início"

O EmulationStation do EmuELEC **já tinha** a janela de escolha de save (`GuiSaveState`), ativada por `ShowSaveStates` — agora ligada de fábrica no `es_settings.cfg` da imagem. No fork:

- o **save automático vem primeiro**, com o texto **"CONTINUAR DE ONDE PAREI"**, data/hora e miniatura da tela;
- o item de novo jogo virou **"COMEÇAR DO INÍCIO"**;
- título da janela em pt-BR: "ONDE VOCÊ QUER COMEÇAR?"; slots manuais continuam listados depois.

Arquivo: `es-app/src/guis/GuiSaveState.cpp`.

## 3. Configurações simplificadas

Menu principal (Start) com **6 itens** + modo avançado:

| Item | Abre |
|---|---|
| Wi-Fi | configurações de rede do EmuELEC |
| Parear controle Bluetooth | pareamento automático (`ThreadedBluetooth`) |
| Configurar botões | submenu: **Mapear um controle** (configuração de controle de antes) e **Ordem dos jogadores** (jogadores 1 a 4, ver abaixo) |
| Atualizações | atualizações e downloads (servidor do Arcádia — [ATUALIZACOES.md](ATUALIZACOES.md)) |
| Som e tela | submenu com "Ajustes de áudio" e "Tela" (resolução e opções de vídeo do EmuELEC) |
| Desligar com segurança | confirmação "DESLIGAR O CONSOLE?" e desligamento normal |
| **Modo avançado** | o menu completo original do EmuELEC |

Desligar: `ArcadiaMenuSimples=false` no `es_settings.cfg` volta ao menu completo direto. Em modo Kiosk/Criança o menu simplificado não é usado (mantém o comportamento do EmuELEC).

Arquivos: `es-app/src/guis/GuiMenu.{h,cpp}` (`addArcadiaEntries`, `openArcadiaSomTela`, `openArcadiaBotoes`, parâmetro `arcadiaCompleto`).

## 4. Ordem dos jogadores (até 4 jogadores)

Commit `50df2c3` (16/11/2026), decisão "até 4 jogadores" ([MULTIJOGADOR.md](MULTIJOGADOR.md)):

- **Configurar botões → Ordem dos jogadores**: a tela de atribuição de controles do EmuELEC, só com os jogadores 1 a 4 (`GuiControllersSettings` com o parâmetro `arcadiaOrdem`, aberta por `openArcadiaPlayerOrder`). Cada "JOGADOR n" escolhe um controle conectado ou **AUTOMÁTICO**. **VOLTAR À ORDEM DE CONEXÃO** apaga as escolhas (`INPUT Pn*` = `DEFAULT`).
- **Ordem de conexão**: os controles sem jogador escolhido são ordenados pelo número de instância do SDL (cresce a cada controle conectado), em vez do caminho do dispositivo (`InputManager::computePlayersConfigs`). Opção `ArcadiaOrdemConexao` (padrão `true`); com `false` volta a ordem do EmuELEC.
- O menu completo (Modo avançado → Controles) continua igual, com 8 jogadores.

![Ordem dos jogadores](imagens/wslg/16-ordem-dos-jogadores.png)

## 5. Início só com os consoles favoritos

Commit `92b14a0` (05/12/2026), pedido do usuário: "aparecer os consoles que eu selecionar como favoritos e um botão para abrir os demais".

| Item | Como funciona |
|---|---|
| Com consoles favoritos | o início mostra **só os favoritos** e, no fim, o card **"Outros consoles"** (sistema virtual `arcadia-outros`, sem jogos; arte em `temas/arcadia/logos/arcadia-outros.png`) |
| A no "Outros consoles" | abre a grade completa (favoritos, coleções e demais consoles), com o cursor no primeiro que não estava no início |
| B na grade completa | volta ao início só com favoritos (legenda "VOLTAR AOS FAVORITOS"); no início só com favoritos o B não abre a barra de navegação |
| X (aleatório) | sorteia entre os consoles que estão na tela |
| Y segurado no último favorito | o console sai da tela; sem favoritos, o início volta a ser a grade completa |
| Console selecionado | moldura dourada grossa em volta do card, card maior (10%) e os outros levemente apagados (tema 06/12/2026) |
| Ao ligar | abre sempre pelos favoritos, mesmo que o último console usado não seja um deles (`ViewController::goToStart`) |
| Voltando de um console que não é favorito | a tela inicial abre na grade completa, com o cursor nele |
| Desligar | `ArcadiaInicioFavoritos=false` no `es_settings.cfg` |

Arquivos: `es-app/src/views/SystemView.{h,cpp}` (`arcadiaModoFavoritos`, `arcadiaCardOutros`, `arcadiaMostrarTodos`), `es-app/src/views/ViewController.cpp`, `es-core/src/Settings.cpp`.

## 6. Jogos favoritos primeiro, o resto em "Ver todos os jogos"

| Item | Como funciona |
|---|---|
| Console com jogos favoritos | a lista abre **só com os favoritos** e, no fim, o item **"Ver todos os jogos (N)"** |
| A no "Ver todos os jogos" | abre a lista completa (de A a Z, favoritos com ★ no lugar normal), com o cursor no primeiro jogo não favorito; ali se favorita segurando o Y (botão de cima, o "x" do EmulationStation) |
| Favoritar na lista completa | o cursor **fica no mesmo jogo** e a lista continua completa (mesmo sendo o primeiro favorito do console), para seguir procurando — commit `81e9fc3`; a opção "favoritos no topo" não vale para consoles com esta função ligada |
| Desfavoritar na lista de favoritos | o jogo sai e o cursor fica na mesma posição |
| B na lista completa | volta à lista de favoritos (legenda "VOLTAR AOS FAVORITOS"); B de novo volta à tela inicial |
| Próxima entrada no console | abre de novo pelos favoritos |
| Sem jogos favoritos, coleções, pastas, busca ativa | lista normal, completa |
| Desligar | `ArcadiaJogosFavoritos=false` no `es_settings.cfg` |

Arquivos: `es-app/src/views/gamelist/ISimpleGameListView.{h,cpp}` (`arcadiaFiltrar`, `arcadiaMostrarTodos`, B em `goBack`), `es-app/src/views/gamelist/BasicGameListView.cpp` (vale para as visões básica, detalhada e de vídeo; a visão em grade não usa).

## Traduções

13 textos novos em `locale/lang/pt_BR/LC_MESSAGES/emulationstation2.po` (validado com `msgfmt --check`): WI-FI, PAREAR CONTROLE BLUETOOTH, CONFIGURAR BOTÕES, ATUALIZAÇÕES, SOM E TELA, TELA, DESLIGAR COM SEGURANÇA, MODO AVANÇADO, FAVORITAR CONSOLE, avisos de favorito, CONTINUAR DE ONDE PAREI, COMEÇAR DO INÍCIO. Em 16/11/2026, mais 6: MAPEAR UM CONTROLE, ORDEM DOS JOGADORES, QUAL CONTROLE CADA JOGADOR USA, JOGADOR %i, AUTOMÁTICO, VOLTAR À ORDEM DE CONEXÃO.

Regra aprendida: **nada de acento em comentários do código C++** — o `xgettext` do build falha com "Non-ASCII comment". Textos com acento só no `.po`.

Jogos traduzidos para PT-BR (patches de fãs aplicados no PC, 510 jogos): ver [TRADUCOES-DE-JOGOS.md](TRADUCOES-DE-JOGOS.md).

## Compilação

- **Teste rápido (x86_64, Ubuntu do WSL):** `ferramentas-arcadia/compilar-teste-wsl.sh` no fork — compilou sem erros em 14/11/2026 (`COMPILACAO-OK`), com `-DENABLE_EMUELEC=1`.
- **Imagem do aparelho (aarch64):** compilou no build completo de 14/11/2026 (binário `ELF 64-bit ARM aarch64`, `.mo` pt-BR com os textos novos) e está na imagem `Arcadia-Amlogic-ng.aarch64-1.0.0` — ver [AMBIENTE-BUILD.md](AMBIENTE-BUILD.md#resultado-do-build-final-14112026-2217).

## O que só pode ser testado no aparelho

| Item | Por quê |
|---|---|
| Y favoritando console, ordem da tela inicial e ★ no card | o RetroBat usa o EmulationStation dele, sem estas mudanças |
| Janela "Continuar de onde parei" com miniatura | depende do save automático do RetroArch do EmuELEC |
| Menu simplificado: Wi-Fi, Bluetooth, botões, atualizações, som/tela, desligar | funções do sistema EmuELEC (scripts `batocera-*`, `emuelec-*`) |
| Recursos do tema no ES do EmuELEC (grade, `itemTemplate`, `{system:total}`) | testados no ES do RetroBat, que é mais novo |

### Primeiro teste no X2 Pro (04/12/2026, cartão original de 64 GB, ainda sem jogos)

| Item | Resultado |
|---|---|
| Boot com o `dtb.img` do aparelho original | ✅ vídeo no monitor e boot completo |
| Tela inicial | ✅ título "Arcádia — Escolha um console", cards Continuar jogando / Favoritos / Todos os jogos, ajuda em português |
| Menu (Start) | ✅ Wi-Fi, Parear controle Bluetooth, Configurar botões, Atualizações, Som e tela, Desligar com segurança, Modo avançado; rodapé "ARCÁDIA 1.0.0 - IP …" |
| Wi-Fi | ✅ conectou |
| Hora | ✅ certa (Brasília) depois do Wi-Fi; antes da rede estava atrasada (o aparelho não tem relógio com bateria) |
| Controles da caixa | aparecem como "Xbox 360 Controller"; houve aviso "desconectado" (provavelmente economia de energia) |
| Y na tela inicial | não testável ainda: o código ignora coleções e o card Setup; o usuário viu a seleção "mudar de um card para outro" (conferir se o botão Y do controle não está trocado com o X/aleatório) |

**A corrigir no próximo build:**

1. Abertura: as duas telas antes do menu (boot e "LOADING") ainda são do EmuELEC (`distributions/EmuELEC/splash/Amlogic-ng/splash-1080.png`, `boot-logo*.bmp.gz` e a tela de carregamento); a abertura clara do Arcádia não apareceu.
2. Card "Setup" (ferramentas do EmuELEC, 23 itens) na tela inicial, sem estilo do tema. **Corrigido (05/12):** `HiddenSystems=setup` no `es_settings.cfg` de fábrica e no aparelho (`ferramentas/aparelho/remoto/esconder-setup.sh`); volta em Coleções > Sistemas exibidos.
3. Atalho "Ir para o fabricante" (botão da barra de navegação, `SystemView.cpp` `showNavigationBar`): título cortado, grupos em inglês ("COLLECTIONS", "EMUELEC"), "COLLECTIONS" repetido (o card Setup quebra o grupo) e botão "VOLTAR" sobreposto à barra de ajuda.
4. Imagem dos jogos (05/12): Super Nintendo em 1080p sem filtro fica "quadriculado" (256×224 ampliado ~4,8× no seco), ruim no monitor de 24" e pior na TV de 50". Definir filtro padrão para os consoles 8/16 bits (`<sistema>.shaderset` no `emuelec.conf`; opções já no build: `crt/zfast-crt.glslp`, `crt/crt-pi.glslp`, `sharp/sharp-bilinear-simple.glslp`), N64/PS1 sem filtro. **Escolhido em 06/12/2026: "Nítido suave"** (`sharp/sharp-bilinear-simple.glslp`) em 49 consoles de 8/16 bits, no `emuelec.conf` do pacote e do aparelho (backup em `/storage/arcadia-backup-20261206-003109-filtro`); comparação mostrada ao usuário com uma tela do Donkey Kong Country.
5. Legendas dos botões (05/12): a barra de ajuda não bate com o que os botões fazem na lista de jogos (`InputConfig.cpp` `buttonImage`/`AssignActionButtons`). O controle da caixa (foto 05/12: sem fio genérico, SELECT/START/MODE, letras no padrão Xbox: Y em cima, X à esquerda, B à direita, A embaixo, só L e R) é lido como "Xbox 360 Controller". O ES confirma com o "a" na posição Nintendo (botão da DIREITA, escrito B) e volta com o de baixo (escrito A), ao contrário do que está impresso. **Corrigido (05/12):** `InvertButtons=true` no `es_settings.cfg` de fábrica (A de baixo confirma, B da direita volta; o RetroArch segue via `menu_swap_ok_cancel_buttons`). Aplicado também no aparelho por SSH (`ferramentas/aparelho/remoto/corrigir-controle.sh`). **Letras da legenda (05/12):** o ES desenha os ícones pela posição Nintendo, por isso a barra dizia "B SELECIONAR" para o botão onde está impresso A. O tema agora troca os ícones (`iconA/iconB/iconX/iconY` no `helpsystem`, ícones em `temas/arcadia/arte/ajuda/`), e a legenda mostra A = selecionar, X = favoritar e Y = aleatório, conferido por foto da tela do aparelho (`fbgrab`).
6. Sair do jogo (05/12): Select + Start/X/R1 não funcionam no aparelho. O controle é reconhecido como "Xbox 360 Controller", e o autoconfig `packages/sx05re/emuelec/gamepads/Xbox 360 Controller.cfg` usa como hotkey o botão 8 (o botão central/Guide), não o Select (6). Além disso, Hotkey + B (botão 0) é **reset**. O controle da caixa **não tem** botão central (o MODE só troca direcional/analógico), então nenhum atalho funciona. **Corrigido (05/12):** hotkey = Select (6) no autoconfig `Xbox 360 Controller.cfg` e nos dois blocos Xbox do `es_input.cfg` de fábrica; `input_reset_btn` removido. Aplicado também no aparelho por SSH. **Mais duas causas corrigidas (05/12):** o RetroArch vinha com `quit_press_twice = true` (era preciso apertar Select+Start **duas vezes**) — agora `false` no `retroarch.cfg` de fábrica (`libretro_base/retroarch/package.mk`) e no aparelho; e os atalhos passaram a aparecer na **tela de carregamento do jogo** (`loading-game.png` e `loading-game-std.png`, gerados por `ferramentas/tema/gerar-arte.ps1 -SoCarregamento`): "Durante o jogo: segure SELECT e aperte" START = sair, Y = menu do jogo, R1 = salvar, L1 = carregar, ↑↓ = volume, R2 = acelerar. No `emuelec.conf` de fábrica: `ee_splashloading=0` (sempre essa tela; o modo 3 trocava pela capa do jogo, escondendo os atalhos) e `ee_splash_loading_duration=2` (2 s a mais para dar tempo de ler). Aplicado no aparelho. O L2 (voltar no tempo) não aparece porque o `rewind_enable` está desligado. Ainda falta: uma ajuda com os atalhos dentro do menu.
7. Idioma (05/12): telas do EmuELEC (Modo avançado → "EMUELEC SETTINGS", splash, zona de perigo, remapeamento etc.) apareciam em inglês. No fork do ES (`arcadia`, ainda sem commit): 12 títulos fixos passaram a usar `_()` e o `pt_BR/emulationstation2.po` ganhou 182 traduções (180 novas + 2 que estavam vazias). Sobraram só siglas/números (16:9, GBC, SGB, OSAKA, PARIS). **Conferido (05/12)** com `msgfmt --check` no WSL: havia 2 frases duplicadas com entradas obsoletas (`#~`), que foram removidas; agora passa com 1330 traduções. O idioma do ES vem do `emuelec.conf` (`system.language=pt_BR`), não do `Language` do `es_settings.cfg`.
8. Facilidade de uso (05/12): o usuário não conseguiu chegar sozinho em "Mapear um controle" — com OK/voltar trocados (item 5) e sem atalho para sair do jogo (item 6), o sistema fica difícil. O controle da caixa precisa funcionar certo de fábrica, sem precisar mapear nada.
9. Botões "pelas letras" (05/12, pedido do usuário): no jogo, o A impresso no controle agora é o A do jogo, o B é o B, o X é o X e o Y é o Y. O autoconfig continua posicional (botão de baixo = B do RetroPad), então a troca é feita por **remapeamento por núcleo** do RetroArch, só nos núcleos Nintendo: `packages/sx05re/emuelec/config/retroarch/config/remappings/<Núcleo>/<Núcleo>.rmp`, com os jogadores 1 a 5 (`input_playerN_btn_a = "0"`, `_btn_b = "8"`, `_btn_x = "1"`, `_btn_y = "9"`). Os núcleos são Snes9x (e as versões 2002/2005 Plus/2010), Mesen-S, Beetle Supafaust, Nestopia, FCEUmm, FCEUmm_mod, Mesen, Gambatte, Gearboy, SameBoy, TGB Dual, mGBA, VBA-M, VBA Next e gpSP. Os outros consoles (Mega Drive, PS1, arcade e N64) **não mudam**, porque os botões deles não têm essas letras. O nome da pasta é o `corename` do `.info` do núcleo; o do FCEUmm_mod não foi confirmado no binário, mas ele não é o padrão de nenhum console. Aplicado no aparelho (`ferramentas/aparelho/remoto/botoes-pelas-letras.sh`), e o log do RetroArch confirmou "Core-specific remap found" no SNES, NES, GB e GBA (`testar-remap.sh`, sem vídeo nem áudio).
10. Acesso remoto (05/12): uma chave SSH (`ferramentas/aparelho/remoto/chave/`, fora do Git) foi instalada no console com `instalar-chave.ps1`, e os scripts em `ferramentas/aparelho/remoto/` passaram a rodar sem pedir senha. Para revogar, basta apagar `/storage/.ssh/authorized_keys` no console.
