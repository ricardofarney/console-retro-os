# Arcádia — gera as artes do tema v0.2 (estilo "colorido por console", ver docs/DESIGN.md).
# Uso (PowerShell no Windows):
#   powershell -ExecutionPolicy Bypass -File ferramentas\tema\gerar-arte.ps1           # tema completo
#   powershell -ExecutionPolicy Bypass -File ferramentas\tema\gerar-arte.ps1 -Previa   # só os ajustes da prévia (RetroBat)
# Saída: temas\arcadia\{arte,logos,cores} e as telas de abertura em
#        packages\sx05re\emuelec\config\splash (usadas pelo EmuELEC antes do EmulationStation abrir).
# Para mudar nome/cor de um console, edite a tabela $sistemas e rode de novo.
#   powershell -ExecutionPolicy Bypass -File ferramentas\tema\gerar-arte.ps1 -SoCarregamento   # só as telas de carregamento do jogo
#   powershell -ExecutionPolicy Bypass -File ferramentas\tema\gerar-arte.ps1 -SoFundo          # só o fundo ilustrado da tela inicial
param([switch]$Previa, [switch]$SoCarregamento, [switch]$SoFundo)
Add-Type -AssemblyName System.Drawing
$ErrorActionPreference = 'Stop'

$raiz   = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$tema   = if ($Previa) { Join-Path $raiz 'ferramentas\previa\ajustes-tema' } else { Join-Path $raiz 'temas\arcadia' }
$arte   = Join-Path $tema 'arte'
$logos  = Join-Path $tema 'logos'
$claros = Join-Path $logos 'claro'
$cores  = Join-Path $tema 'cores'
$splashEE = Join-Path $raiz 'packages\sx05re\emuelec\config\splash'
foreach ($d in $logos, $claros, $cores) { New-Item -ItemType Directory -Force $d | Out-Null }
if (-not $Previa) { New-Item -ItemType Directory -Force $arte | Out-Null }

# ---------------- Cores base (docs/DESIGN.md) ----------------
$FUNDO = 'F4F1EA'; $TEXTO = '2C2C2A'; $TEXTO2 = '5F5E5A'; $OUTROS = '888780'

# id (pasta de roms / system.theme) ; nome exibido ; fabricante ; cor (vazio = demais consoles #888780)
$sistemas = @"
auto-lastplayed;Continuar jogando;de onde você parou;2C2C2A
auto-favorites;Favoritos;seus jogos preferidos;C9A227
auto-allgames;Todos os jogos;biblioteca completa;888780
arcadia-outros;Outros consoles;todos os consoles;5B3FA8
atari2600;Atari 2600;Atari;D85A30
atari7800;Atari 7800;Atari;993C1D
nes;NES;Nintendo;A32D2D
famicom;Famicom;Nintendo;A32D2D
fds;Famicom Disk System;Nintendo;A32D2D
snes;Super Nintendo;Nintendo;534AB7
sfc;Super Famicom;Nintendo;534AB7
n64;Nintendo 64;Nintendo;0F6E56
gb;Game Boy;Nintendo;3B6D11
gbc;Game Boy Color;Nintendo;639922
gba;Game Boy Advance;Nintendo;3C3489
mastersystem;Master System;SEGA;378ADD
megadrive;Mega Drive;SEGA;185FA5
genesis;Mega Drive;SEGA;185FA5
segacd;Sega CD;SEGA;0C447C
megacd;Sega CD;SEGA;0C447C
sega32x;Sega 32X;SEGA;0C447C
gamegear;Game Gear;SEGA;1D9E75
psx;PlayStation;Sony;5F5E5A
pcengine;PC Engine;NEC;BA7517
pcenginecd;PC Engine CD;NEC;BA7517
supergrafx;SuperGrafx;NEC;BA7517
neogeo;Neo Geo;SNK;854F0B
neocd;Neo Geo CD;SNK;854F0B
neogeocd;Neo Geo CD;SNK;854F0B
arcade;Arcade;Fliperama;993556
mame;Arcade (MAME);Fliperama;993556
fbneo;Arcade (FBNeo);Fliperama;993556
cps1;CPS-1;Capcom;993556
cps2;CPS-2;Capcom;993556
cps3;CPS-3;Capcom;993556
ngp;Neo Geo Pocket;SNK;D4537E
ngpc;Neo Geo Pocket Color;SNK;D4537E
wonderswan;WonderSwan;Bandai;444441
wonderswancolor;WonderSwan Color;Bandai;444441
wswan;WonderSwan;Bandai;444441
wswanc;WonderSwan Color;Bandai;444441
msx;MSX;ASCII;E24B4A
msx2;MSX2;ASCII;E24B4A
nds;Nintendo DS;Nintendo;
3ds;Nintendo 3DS;Nintendo;
virtualboy;Virtual Boy;Nintendo;
gamecube;GameCube;Nintendo;
wii;Wii;Nintendo;
gameandwatch;Game & Watch;Nintendo;
pokemini;Pokémon mini;Nintendo;
sg-1000;SG-1000;SEGA;
saturn;Saturn;SEGA;
dreamcast;Dreamcast;SEGA;
naomi;NAOMI;SEGA;
atomiswave;Atomiswave;Sammy;
ps2;PlayStation 2;Sony;
psp;PSP;Sony;
pcfx;PC-FX;NEC;
atari5200;Atari 5200;Atari;
atari800;Atari 8 bits;Atari;
atarist;Atari ST;Atari;
lynx;Lynx;Atari;
jaguar;Jaguar;Atari;
colecovision;ColecoVision;Coleco;
intellivision;Intellivision;Mattel;
vectrex;Vectrex;GCE;
odyssey2;Odyssey²;Philips;
o2em;Odyssey²;Philips;
3do;3DO;Panasonic;
cdi;CD-i;Philips;
amiga;Amiga;Commodore;
amigacd32;Amiga CD32;Commodore;
c64;Commodore 64;Commodore;
amstradcpc;Amstrad CPC;Amstrad;
zxspectrum;ZX Spectrum;Sinclair;
zx81;ZX81;Sinclair;
x68000;X68000;Sharp;
pc98;PC-98;NEC;
dos;MS-DOS;PC;
pc;PC;Windows;
scummvm;ScummVM;Aventuras;
ports;Jogos portados;PC;
openbor;OpenBOR;Pancadaria;
pico8;PICO-8;Lexaloffle;
tic80;TIC-80;Fantasy console;
easyrpg;RPG Maker;EasyRPG;
solarus;Solarus;Aventuras;
moonlight;Moonlight;Streaming;
kodi;Kodi;Mídia;
nesh;NES Hacks;Hacks de fãs;A32D2D
snesh;Super Nintendo Hacks;Hacks de fãs;534AB7
genh;Mega Drive Hacks;Hacks de fãs;185FA5
megadrive-japan;Mega Drive Japão;SEGA;185FA5
fbn;Arcade (FBNeo);Fliperama;993556
daphne;Daphne;Laserdisc;
uzebox;Uzebox;Retrô caseiro;
mplayer;Vídeos;Mídia;
"@

# Logomarcas (tema Carbon, ver ferramentas-externas/logos-carbon/ORIGEM.txt), convertidas em PNG por
# ferramentas/tema/logos-para-png.sh. Por padrão o logo tem o mesmo nome do console; aqui ficam as exceções.
# Console sem logo (ou com logo vazio aqui) ganha o nome escrito na cor do console.
$pastaLogos = Join-Path (Split-Path -Parent $raiz) 'ferramentas-externas\logos-carbon\png'
$logoDe = @{
  'genesis'='megadrive'; 'megadrive-japan'='megadrive'; 'genh'='megadrive'; 'megacd'='segacd'
  'nesh'='nes'; 'snesh'='snes'; 'pcenginecd'='pce-cd'; 'neocd'='neogeo'; 'neogeocd'='neogeo'
  'fbneo'='arcade'; 'fbn'='arcade'; 'wswan'='wonderswan'; 'wswanc'='wonderswancolor'
  'gamecube'='gc'; 'lynx'='atarilynx'; 'jaguar'='atarijaguar'; 'o2em'='odyssey2'; 'dos'='pc'
  'auto-lastplayed'=''; 'auto-favorites'=''; 'auto-allgames'=''; 'kodi'=''; 'arcadia-outros'=''
  'fds'=''   # o SVG do Carbon perde uma letra na conversão ("FAMILY COMP TER")
}
if ($Previa) { $sistemas = 'retrobat;Configurações;RetroBat (só na prévia);' }

# Ordem dos quadradinhos da abertura (paleta do DESIGN.md)
$paleta = 'D85A30','993C1D','A32D2D','534AB7','0F6E56','3B6D11','639922','3C3489','378ADD','185FA5','0C447C','1D9E75','5F5E5A','BA7517','854F0B','993556','D4537E','444441','E24B4A','888780'

# ---------------- Utilidades ----------------
function Cor([string]$hex, [int]$alfa = 255) {
  [System.Drawing.Color]::FromArgb($alfa, [Convert]::ToInt32($hex.Substring(0,2),16), [Convert]::ToInt32($hex.Substring(2,2),16), [Convert]::ToInt32($hex.Substring(4,2),16))
}
function Clarear([string]$hex, [double]$quanto) {   # mistura com branco (0..1)
  $c = Cor $hex
  $r = [int]($c.R + (255 - $c.R) * $quanto); $g = [int]($c.G + (255 - $c.G) * $quanto); $b = [int]($c.B + (255 - $c.B) * $quanto)
  '{0:X2}{1:X2}{2:X2}' -f $r, $g, $b
}
function Escurecer([string]$hex, [double]$quanto) {
  $c = Cor $hex
  '{0:X2}{1:X2}{2:X2}' -f [int]($c.R * (1 - $quanto)), [int]($c.G * (1 - $quanto)), [int]($c.B * (1 - $quanto))
}
function Arredondado([float]$x, [float]$y, [float]$w, [float]$h, [float]$r) {
  $p = New-Object System.Drawing.Drawing2D.GraphicsPath
  $d = $r * 2
  $p.AddArc($x, $y, $d, $d, 180, 90); $p.AddArc($x + $w - $d, $y, $d, $d, 270, 90)
  $p.AddArc($x + $w - $d, $y + $h - $d, $d, $d, 0, 90); $p.AddArc($x, $y + $h - $d, $d, $d, 90, 90)
  $p.CloseFigure(); $p
}
function NovaTela([int]$w, [int]$h) {
  $bmp = New-Object System.Drawing.Bitmap $w, $h
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $g.TextRenderingHint = [System.Drawing.Text.TextRenderingHint]::AntiAliasGridFit
  $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
  @($bmp, $g)
}
function Salvar($bmp, $g, $arquivo) { $g.Dispose(); $bmp.Save($arquivo, [System.Drawing.Imaging.ImageFormat]::Png); $bmp.Dispose() }
function Fonte([float]$px, [string]$estilo = 'Bold') {
  New-Object System.Drawing.Font 'Segoe UI', $px, ([System.Drawing.FontStyle]::$estilo), ([System.Drawing.GraphicsUnit]::Pixel)
}
function Ajustar($g, [string]$texto, [float]$px, [float]$largura, [string]$estilo = 'Bold') {
  do { $f = Fonte $px $estilo; $m = $g.MeasureString($texto, $f); if ($m.Width -gt $largura) { $px -= 2 } } while ($m.Width -gt $largura -and $px -gt 16)
  $f
}
$utf8 = New-Object System.Text.UTF8Encoding $false

# ---------------- Tela de abertura (EmuELEC e EmulationStation) ----------------
# Logomarca escolhida pelo usuário (opção 1, pixel 8-bit — opcoes-logo.ps1 + prancha-logos.sh).
# Desenhada sem suavizar, centralizada na faixa pedida; sem o arquivo, volta ao nome escrito.
$logoArcadia = Join-Path $arte 'logo-arcadia.png'
function Logomarca($g, [float]$w, [float]$y, [float]$altura, [float]$fonte) {
  if (Test-Path $logoArcadia) {
    $img = [System.Drawing.Image]::FromFile($logoArcadia)
    $lw = $img.Width * $altura / $img.Height
    $modo = $g.InterpolationMode; $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::NearestNeighbor
    $g.DrawImage($img, [float](($w - $lw) / 2), $y, [float]$lw, $altura)
    $g.InterpolationMode = $modo; $img.Dispose()
  } else {
    $centro = New-Object System.Drawing.StringFormat; $centro.Alignment = 'Center'; $centro.LineAlignment = 'Center'
    $g.DrawString('Arcádia', (Fonte $fonte 'Bold'), (New-Object System.Drawing.SolidBrush (Cor $TEXTO)), (New-Object System.Drawing.RectangleF 0, $y, $w, $altura), $centro)
  }
}

function Abertura([int]$w, [int]$h, [string]$arquivo, [string]$legenda, [double]$progresso, [bool]$comBarra) {
  $t = NovaTela $w $h; $bmp = $t[0]; $g = $t[1]
  $g.Clear((Cor $FUNDO))
  $esc = $h / 1080.0
  # fileira de quadradinhos
  $lado = [int](46 * $esc); $vao = [int](14 * $esc); $n = $paleta.Count
  $total = $n * $lado + ($n - 1) * $vao
  $x0 = ($w - $total) / 2; $yq = $h * 0.33
  for ($i = 0; $i -lt $n; $i++) {
    $g.FillPath((New-Object System.Drawing.SolidBrush (Cor $paleta[$i])), (Arredondado ($x0 + $i * ($lado + $vao)) $yq $lado $lado ($lado * 0.24)))
  }
  # nome e slogan
  $centro = New-Object System.Drawing.StringFormat; $centro.Alignment = 'Center'; $centro.LineAlignment = 'Center'
  Logomarca $g $w ($h * 0.40) (230 * $esc) (190 * $esc)
  $g.DrawString($legenda, (Fonte (46 * $esc) 'Regular'), (New-Object System.Drawing.SolidBrush (Cor $TEXTO2)), (New-Object System.Drawing.RectangleF 0, ($h * 0.61), $w, (70 * $esc)), $centro)
  if ($comBarra) {
    $bw = $w * 0.36; $bh = [Math]::Max(8, 12 * $esc); $bx = ($w - $bw) / 2; $by = $h * 0.80
    $g.FillPath((New-Object System.Drawing.SolidBrush (Cor 'E2DED3')), (Arredondado $bx $by $bw $bh ($bh / 2)))
    if ($progresso -gt 0) { $g.FillPath((New-Object System.Drawing.SolidBrush (Cor $TEXTO)), (Arredondado $bx $by ([Math]::Max($bh, $bw * $progresso)) $bh ($bh / 2))) }
  }
  Salvar $bmp $g $arquivo
}

# ---------------- Tela de carregamento do jogo, com os atalhos do controle ----------------
# Atalhos do "Xbox 360 Controller.cfg" (hotkey = SELECT). Se mudar lá, mude aqui e rode com -SoCarregamento.
$atalhos = @(
  @('START', 'Sair do jogo'),
  @('Y',     'Menu do jogo'),
  @('R1',    'Salvar o jogo'),
  @('L1',    'Carregar o jogo salvo'),
  @('↑ ↓',   'Volume'),
  @('R2',    'Acelerar (liga/desliga)')
)
function Carregamento([int]$w, [int]$h, [string]$arquivo) {
  $t = NovaTela $w $h; $bmp = $t[0]; $g = $t[1]
  $g.Clear((Cor $FUNDO))
  $esc = [Math]::Min($h / 1080.0, $w / 1920.0)
  $centro = New-Object System.Drawing.StringFormat; $centro.Alignment = 'Center'; $centro.LineAlignment = 'Center'
  # quadradinhos, nome, legenda e barra (mais acima que na abertura, para caber o quadro de atalhos)
  $lado = [int](34 * $esc); $vao = [int](11 * $esc); $n = $paleta.Count
  $total = $n * $lado + ($n - 1) * $vao
  $topo = ($h - 805 * $esc) / 2     # conjunto (805 px na escala 1080) centralizado na vertical
  $x0 = ($w - $total) / 2; $yq = $topo
  for ($i = 0; $i -lt $n; $i++) {
    $g.FillPath((New-Object System.Drawing.SolidBrush (Cor $paleta[$i])), (Arredondado ($x0 + $i * ($lado + $vao)) $yq $lado $lado ($lado * 0.24)))
  }
  Logomarca $g $w ($topo + 50 * $esc) (170 * $esc) (130 * $esc)
  $g.DrawString('carregando o jogo…', (Fonte (40 * $esc) 'Regular'), (New-Object System.Drawing.SolidBrush (Cor $TEXTO2)), (New-Object System.Drawing.RectangleF 0, ($topo + 215 * $esc), $w, (60 * $esc)), $centro)
  $bw = 520 * $esc; $bh = [Math]::Max(8, 10 * $esc); $bx = ($w - $bw) / 2; $by = $topo + 295 * $esc
  $g.FillPath((New-Object System.Drawing.SolidBrush (Cor 'E2DED3')), (Arredondado $bx $by $bw $bh ($bh / 2)))
  $g.FillPath((New-Object System.Drawing.SolidBrush (Cor $TEXTO)), (Arredondado $bx $by ($bw * 0.7) $bh ($bh / 2)))
  # quadro branco com os atalhos
  $pw = 1240 * $esc; $ph = 400 * $esc; $px = ($w - $pw) / 2; $py = $topo + 405 * $esc
  $g.FillPath([System.Drawing.Brushes]::White, (Arredondado $px $py $pw $ph (28 * $esc)))
  $esq = New-Object System.Drawing.StringFormat; $esq.Alignment = 'Near'; $esq.LineAlignment = 'Center'
  $titulo = 'Durante o jogo: segure SELECT e aperte'
  $g.DrawString($titulo, (Fonte (40 * $esc) 'Bold'), (New-Object System.Drawing.SolidBrush (Cor $TEXTO)), (New-Object System.Drawing.RectangleF $px, ($py + 28 * $esc), $pw, (60 * $esc)), $centro)
  $colW = ($pw - 120 * $esc) / 2; $linH = 84 * $esc; $y0 = $py + 120 * $esc
  for ($i = 0; $i -lt $atalhos.Count; $i++) {
    $col = $i % 2; $lin = [Math]::Floor($i / 2)
    $cx = $px + 60 * $esc + $col * ($colW + 0); $cy = $y0 + $lin * $linH
    $fChip = Fonte (32 * $esc) 'Bold'
    $chipW = 0; foreach ($a in $atalhos) { $chipW = [Math]::Max($chipW, $g.MeasureString($a[0], $fChip).Width + 36 * $esc) }; $chipH = 62 * $esc
    $g.FillPath((New-Object System.Drawing.SolidBrush (Cor $TEXTO)), (Arredondado $cx $cy $chipW $chipH (14 * $esc)))
    $g.DrawString($atalhos[$i][0], $fChip, [System.Drawing.Brushes]::White, (New-Object System.Drawing.RectangleF $cx, $cy, $chipW, $chipH), $centro)
    $g.DrawString($atalhos[$i][1], (Fonte (36 * $esc) 'Regular'), (New-Object System.Drawing.SolidBrush (Cor $TEXTO)), (New-Object System.Drawing.RectangleF ($cx + $chipW + 24 * $esc), $cy, ($colW - $chipW - 30 * $esc), $chipH), $esq)
  }
  Salvar $bmp $g $arquivo
}
# ---------------- Fundo da tela inicial: mapa de mundo em pixel art (ilustração original do Arcádia) ----------------
# Desenhado em 480x270 sem suavização e ampliado 4x "no seco" (efeito pixel art); véu claro por cima para
# os cards e textos continuarem legíveis. Tudo determinístico (mesma imagem a cada execução).
function FundoMapa([string]$arquivo) {
  $W = 480; $H = 270
  $bmp = New-Object System.Drawing.Bitmap $W, $H
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::None
  function Pincel([string]$hex, [int]$a = 255) { New-Object System.Drawing.SolidBrush (Cor $hex $a) }
  $g.Clear((Cor 'BFE0EA'))
  # ondas
  $onda = Pincel 'DDF0F5'
  $rnd = New-Object System.Random 7
  for ($i = 0; $i -lt 70; $i++) { $x = $rnd.Next(0, $W); $y = $rnd.Next(0, $H); $g.FillRectangle($onda, $x, $y, 4, 1); $g.FillRectangle($onda, $x + 4, $y - 1, 3, 1) }
  # ilhas: areia e grama (mesmas elipses, grama recuada)
  $ilhas = @(
    @(18,80,170,140), @(70,58,120,100), @(40,170,140,70),
    @(178,22,125,78), @(220,36,100,64),
    @(292,100,170,120), @(330,78,120,90), @(306,176,120,70),
    @(196,200,70,40), @(398,16,60,36)
  )
  foreach ($e in $ilhas) { $g.FillEllipse((Pincel 'E9D8A6'), $e[0], $e[1], $e[2], $e[3]) }
  foreach ($e in $ilhas) { $g.FillEllipse((Pincel 'A9D18E'), $e[0] + 5, $e[1] + 5, $e[2] - 10, $e[3] - 10) }
  foreach ($e in $ilhas) { $g.FillEllipse((Pincel '98C47C'), $e[0] + 14, $e[1] + 14, $e[2] - 28, $e[3] - 30) }
  # morros
  foreach ($m in @(@(60,105,34,26), @(96,92,26,20), @(350,104,32,24), @(250,48,24,18), @(150,190,28,20))) {
    $g.FillEllipse((Pincel '6FA15A'), $m[0], $m[1], $m[2], $m[3])
    $g.FillEllipse((Pincel '8CBF72'), $m[0] + 4, $m[1] + 3, $m[2] - 12, [int]($m[3] / 2))
  }
  # árvores
  for ($i = 0; $i -lt 46; $i++) {
    $e = $ilhas[$rnd.Next(0, $ilhas.Count)]
    $x = $e[0] + 14 + $rnd.Next(0, [Math]::Max(1, $e[2] - 34)); $y = $e[1] + 12 + $rnd.Next(0, [Math]::Max(1, $e[3] - 34))
    $g.FillRectangle((Pincel '7A5230'), $x + 2, $y + 5, 2, 3)
    $g.FillEllipse((Pincel '4F8A3E'), $x, $y, 7, 7)
    $g.FillRectangle((Pincel '6FAF57'), $x + 2, $y + 1, 2, 2)
  }
  # caminho pontilhado entre as fases (nas cores do Arcádia)
  $fases = @(@(62,150), @(118,122), @(150,180), @(212,66), @(266,60), @(332,128), @(392,112), @(420,186), @(352,206), @(228,220))
  $terra = Pincel '8A6A3A'
  for ($i = 0; $i -lt $fases.Count - 1; $i++) {
    $a = $fases[$i]; $b = $fases[$i + 1]
    $dx = $b[0] - $a[0]; $dy = $b[1] - $a[1]; $d = [Math]::Sqrt($dx * $dx + $dy * $dy); $n = [int]($d / 6)
    for ($k = 1; $k -lt $n; $k++) { $g.FillRectangle($terra, [int]($a[0] + $dx * $k / $n), [int]($a[1] + $dy * $k / $n), 2, 2) }
  }
  # castelo na ilha da direita
  $pedra = Pincel 'A29FAA'; $sombraC = Pincel '7E7B86'
  $g.FillRectangle($pedra, 396, 140, 30, 20); $g.FillRectangle($sombraC, 396, 156, 30, 4)
  foreach ($tx in 392, 420) { $g.FillRectangle($pedra, $tx, 130, 10, 30); for ($c = 0; $c -lt 3; $c++) { $g.FillRectangle($pedra, $tx + $c * 4, 127, 2, 3) } }
  $g.FillRectangle((Pincel '5A4636'), 407, 150, 8, 10)
  $g.FillRectangle((Pincel '2C2C2A'), 425, 116, 1, 12); $g.FillRectangle((Pincel 'E24B4A'), 426, 116, 7, 5)
  # fases (círculos coloridos com anel branco)
  for ($i = 0; $i -lt $fases.Count; $i++) {
    $f = $fases[$i]; $cor = $paleta[($i * 3) % $paleta.Count]
    $g.FillEllipse((Pincel '2C2C2A' 90), $f[0] - 6, $f[1] - 4, 13, 11)
    $g.FillEllipse((Pincel 'FFFFFF'), $f[0] - 6, $f[1] - 6, 12, 12)
    $g.FillEllipse((Pincel $cor), $f[0] - 4, $f[1] - 4, 8, 8)
  }
  # nuvens
  foreach ($n in @(@(40,24), @(300,10), @(150,238), @(440,236))) {
    $nuvem = Pincel 'FFFFFF' 215
    $g.FillEllipse($nuvem, $n[0], $n[1] + 4, 22, 10); $g.FillEllipse($nuvem, $n[0] + 8, $n[1], 18, 12); $g.FillEllipse($nuvem, $n[0] + 18, $n[1] + 5, 18, 9)
  }
  $g.Dispose()
  # amplia 4x sem suavizar e aplica o véu
  $t = NovaTela 1920 1080; $big = $t[0]; $G = $t[1]
  $G.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::NearestNeighbor
  $G.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::Half
  $G.DrawImage($bmp, 0, 0, 1920, 1080); $bmp.Dispose()
  $G.FillRectangle((New-Object System.Drawing.SolidBrush (Cor $FUNDO 70)), 0, 0, 1920, 1080)
  $topo = New-Object System.Drawing.Drawing2D.LinearGradientBrush (New-Object System.Drawing.Rectangle 0, 0, 1920, 240), (Cor $FUNDO 240), (Cor $FUNDO 0), 90
  $G.FillRectangle($topo, 0, 0, 1920, 240)
  $base = New-Object System.Drawing.Drawing2D.LinearGradientBrush (New-Object System.Drawing.Rectangle 0, 960, 1920, 121), (Cor $FUNDO 0), (Cor $FUNDO 240), 90
  $G.FillRectangle($base, 0, 960, 1920, 120)
  Salvar $big $G $arquivo
}

# Fundo a partir da imagem escolhida pelo usuário (fora do Git: ferramentas-externas\fundo-inicio).
# A imagem é vertical: recorta a faixa 16:9 do meio (escrivaninha, monitor e TV), escurece de leve
# para os cards brancos se destacarem e mais forte no topo (título) e na base (legenda dos botões).
$fonteFundo = Join-Path (Split-Path -Parent $raiz) 'ferramentas-externas\fundo-inicio\quarto-retro.jpg'
function FundoImagem([string]$fonte, [string]$arquivo) {
  $img = [System.Drawing.Image]::FromFile($fonte)
  $cw = $img.Width; $ch = [int]($cw * 9 / 16)
  $cy = [int](($img.Height - $ch) * 0.52)
  $t = NovaTela 1920 1080; $big = $t[0]; $G = $t[1]
  $G.PixelOffsetMode = [System.Drawing.Drawing2D.PixelOffsetMode]::HighQuality
  $G.DrawImage($img, (New-Object System.Drawing.Rectangle 0, 0, 1920, 1080), (New-Object System.Drawing.Rectangle 0, $cy, $cw, $ch), [System.Drawing.GraphicsUnit]::Pixel)
  $img.Dispose()
  $escuro = '0E0B16'
  $G.FillRectangle((New-Object System.Drawing.SolidBrush (Cor $escuro 95)), 0, 0, 1920, 1080)
  $topo = New-Object System.Drawing.Drawing2D.LinearGradientBrush (New-Object System.Drawing.Rectangle 0, 0, 1920, 260), (Cor $escuro 225), (Cor $escuro 0), 90
  $G.FillRectangle($topo, 0, 0, 1920, 260)
  $base = New-Object System.Drawing.Drawing2D.LinearGradientBrush (New-Object System.Drawing.Rectangle 0, 940, 1920, 141), (Cor $escuro 0), (Cor $escuro 235), 90
  $G.FillRectangle($base, 0, 940, 1920, 140)
  Salvar $big $G $arquivo
}
function FundoInicio([string]$arquivo) {
  if (Test-Path $fonteFundo) { FundoImagem $fonteFundo $arquivo } else { FundoMapa $arquivo }
}

if ($SoCarregamento) {
  Carregamento 1920 1080 (Join-Path $splashEE 'loading-game.png')
  Carregamento 1280 1024 (Join-Path $splashEE 'loading-game-std.png')
  Write-Host 'Telas de carregamento (com atalhos) geradas.'; return
}
if ($SoFundo) { FundoInicio (Join-Path $arte 'fundo-inicio.png'); Write-Host 'Fundo da tela inicial gerado.'; return }

if (-not $Previa) {
  # fundo branco (tingido pelo tema) e sombra dos cards
  $t = NovaTela 8 8; $t[1].Clear([System.Drawing.Color]::White); Salvar $t[0] $t[1] (Join-Path $arte 'branco.png')
  $t = NovaTela 640 400; $g = $t[1]; $g.Clear([System.Drawing.Color]::Transparent)
  for ($i = 14; $i -ge 1; $i--) { $g.FillPath((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(6, 0, 0, 0))), (Arredondado (20 - $i) (24 - $i) (600 + 2 * $i) (360 + 2 * $i) (40 + $i))) }
  Salvar $t[0] $t[1] (Join-Path $arte 'sombra.png')
  FundoInicio (Join-Path $arte 'fundo-inicio.png')

  # abertura do EmulationStation (sem barra: a barra real é desenhada pelo ES via splash.xml)
  Abertura 1920 1080 (Join-Path $arte 'abertura.png') 'seus clássicos, de onde você parou' 0 $false
  # telas do EmuELEC (show_splash.sh): início e carregamento de jogo, 1920x1080 e 1280x1024 ("std")
  Abertura 1920 1080 (Join-Path $splashEE 'splash-1080.png') 'seus clássicos, de onde você parou' 0.35 $true
  Abertura 1280 1024 (Join-Path $splashEE 'splash-std.png') 'seus clássicos, de onde você parou' 0.35 $true
  Carregamento 1920 1080 (Join-Path $splashEE 'loading-game.png')
  Carregamento 1280 1024 (Join-Path $splashEE 'loading-game-std.png')
}

# ---------------- Cards, logotipos claros e cores por console ----------------
$total = 0
foreach ($linha in ($sistemas -split "`r?`n" | Where-Object { $_.Trim() })) {
  $id, $nome, $fab, $hex = $linha.Split(';')
  if (-not $hex) { $hex = $OUTROS }
  $claro = Clarear $hex 0.88
  $escuro = Escurecer $hex 0.18

  # card 640x400 (v0.3): branco com a logomarca (ou o nome na cor do console) e faixa colorida embaixo.
  # A faixa traz o fabricante à esquerda; a quantidade de jogos é escrita pelo tema à direita da faixa.
  $t = NovaTela 640 400; $bmp = $t[0]; $g = $t[1]; $g.Clear([System.Drawing.Color]::Transparent)
  $forma = Arredondado 0 0 640 400 36
  $g.FillPath([System.Drawing.Brushes]::White, $forma)
  $g.SetClip($forma)
  $faixaY = 318
  $grad = New-Object System.Drawing.Drawing2D.LinearGradientBrush (New-Object System.Drawing.Rectangle 0, $faixaY, 640, 82), (Cor $hex), (Cor $escuro), 0
  $g.FillRectangle($grad, 0, $faixaY, 640, 82)
  $g.ResetClip()
  $meio = New-Object System.Drawing.StringFormat; $meio.Alignment = 'Near'; $meio.LineAlignment = 'Center'
  $g.DrawString($fab.ToUpper(), (Fonte 23 'Bold'), (New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(235, 255, 255, 255))), (New-Object System.Drawing.RectangleF 30, $faixaY, 380, 82), $meio)
  # área da marca: 552 x 250, centralizada acima da faixa
  $ax = 44; $ay = 36; $aw = 552; $ah = 250
  $nomeLogo = if ($logoDe.ContainsKey($id)) { $logoDe[$id] } else { $id }
  $arqLogo = if ($nomeLogo) { Join-Path $pastaLogos "$nomeLogo.png" } else { '' }
  if ($id -eq 'arcadia-outros') {
    # card que abre a grade completa (arcadia-emulationstation): mini-cards coloridos + nome
    $cw = 96; $chh = 60; $gap = 16; $gx = $ax + ($aw - (4 * $cw + 3 * $gap)) / 2; $gy = $ay + 6
    for ($i = 0; $i -lt 8; $i++) {
      $c = $paleta[($i * 2) % $paleta.Count]
      $g.FillPath((New-Object System.Drawing.SolidBrush (Cor $c)), (Arredondado ($gx + ($i % 4) * ($cw + $gap)) ($gy + [Math]::Floor($i / 4) * ($chh + $gap)) $cw $chh 12))
    }
    $centro = New-Object System.Drawing.StringFormat; $centro.Alignment = 'Center'; $centro.LineAlignment = 'Center'
    $g.DrawString($nome, (Ajustar $g $nome 64 $aw), (New-Object System.Drawing.SolidBrush (Cor $escuro)), (New-Object System.Drawing.RectangleF $ax, ($ay + 150), $aw, 100), $centro)
  } elseif ($arqLogo -and (Test-Path $arqLogo)) {
    $img = [System.Drawing.Image]::FromFile($arqLogo)
    $k = [Math]::Min($aw / $img.Width, $ah / $img.Height)
    $lw = $img.Width * $k; $lh = $img.Height * $k
    $g.DrawImage($img, [float]($ax + ($aw - $lw) / 2), [float]($ay + ($ah - $lh) / 2), [float]$lw, [float]$lh)
    $img.Dispose()
  } else {
    $centro = New-Object System.Drawing.StringFormat; $centro.Alignment = 'Center'; $centro.LineAlignment = 'Center'
    $g.DrawString($nome, (Ajustar $g $nome 84 $aw), (New-Object System.Drawing.SolidBrush (Cor $escuro)), (New-Object System.Drawing.RectangleF $ax, $ay, $aw, $ah), $centro)
  }
  Salvar $bmp $g (Join-Path $logos "$id.png")

  # logotipo claro (texto branco) para a faixa das listas
  $t = NovaTela 900 200; $bmp = $t[0]; $g = $t[1]; $g.Clear([System.Drawing.Color]::Transparent)
  $meio = New-Object System.Drawing.StringFormat; $meio.Alignment = 'Near'; $meio.LineAlignment = 'Center'
  $g.DrawString($nome, (Ajustar $g $nome 76 880), [System.Drawing.Brushes]::White, (New-Object System.Drawing.RectangleF 0, 0, 900, 130), $meio)
  $g.DrawString($fab.ToUpper(), (Fonte 30 'Bold'), (New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(215, 255, 255, 255))), (New-Object System.Drawing.RectangleF 4, 128, 900, 60), $meio)
  Salvar $bmp $g (Join-Path $claros "$id.png")

  # cores do console nas telas internas
  $xml = @"
<?xml version="1.0" encoding="UTF-8"?>
<!-- Gerado por ferramentas/tema/gerar-arte.ps1 — $nome ($fab), cor $hex, fundo $claro -->
<theme>
  <formatVersion>7</formatVersion>
  <view name="basic,detailed,video">
    <image name="background"><color>${claro}FF</color></image>
    <image name="faixa"><color>${hex}FF</color></image>
    <textlist name="gamelist">
      <selectorColor>${hex}FF</selectorColor>
      <selectedColor>FFFFFFFF</selectedColor>
      <secondaryColor>${hex}FF</secondaryColor>
      <scrollbarColor>${hex}60</scrollbarColor>
    </textlist>
  </view>
  <view name="detailed,video">
    <image name="painel"><color>FFFFFFD8</color></image>
  </view>
</theme>
"@
  [System.IO.File]::WriteAllText((Join-Path $cores "$id.xml"), $xml, $utf8)
  $total++
}
Write-Host "Arcádia v0.2: $total consoles (cards, logotipos claros e cores)$(if (-not $Previa) { ' + fundo, sombra e 5 telas de abertura' })."
