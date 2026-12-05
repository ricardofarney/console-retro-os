# Arcádia — gera 4 opções de logomarca em estilo retrô (para o usuário escolher).
# Saída: ferramentas\previa\logos-arcadia\opcao-1..4.png (fundo transparente)
#   powershell -ExecutionPolicy Bypass -File ferramentas\tema\opcoes-logo.ps1
# Depois, a prancha comparativa é montada por ferramentas\tema\prancha-logos.sh (WSL/ImageMagick).
Add-Type -AssemblyName System.Drawing
$ErrorActionPreference = 'Stop'

$raiz  = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$saida = Join-Path $raiz 'ferramentas\previa\logos-arcadia'
New-Item -ItemType Directory -Force $saida | Out-Null

$NOME  = 'Arcádia'
$MAIUS = 'ARCÁDIA'
$SUB   = 'CONSOLE RETRÔ'

function Cor([string]$hex, [int]$a = 255) {
  [System.Drawing.Color]::FromArgb($a, [Convert]::ToInt32($hex.Substring(0,2),16), [Convert]::ToInt32($hex.Substring(2,2),16), [Convert]::ToInt32($hex.Substring(4,2),16))
}
function Tela([int]$w, [int]$h) {
  $bmp = New-Object System.Drawing.Bitmap $w, $h
  $g = [System.Drawing.Graphics]::FromImage($bmp)
  $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
  $g.Clear([System.Drawing.Color]::Transparent)
  @($bmp, $g)
}
function Gravar($bmp, $g, [string]$nome) { $g.Dispose(); $bmp.Save((Join-Path $saida $nome), [System.Drawing.Imaging.ImageFormat]::Png); $bmp.Dispose(); Write-Host "  $nome" }
function Texto([string]$t, [string]$fonte, [System.Drawing.FontStyle]$estilo, [float]$tam, [float]$x, [float]$y) {
  $p = New-Object System.Drawing.Drawing2D.GraphicsPath
  $p.AddString($t, (New-Object System.Drawing.FontFamily $fonte), [int]$estilo, $tam, (New-Object System.Drawing.PointF $x, $y), [System.Drawing.StringFormat]::GenericTypographic)
  $p
}
function Caneta([string]$hex, [int]$a, [float]$larg) {
  $c = New-Object System.Drawing.Pen (Cor $hex $a), $larg
  $c.LineJoin = [System.Drawing.Drawing2D.LineJoin]::Round
  $c.StartCap = [System.Drawing.Drawing2D.LineCap]::Round; $c.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
  $c
}
function Gradiente([System.Drawing.RectangleF]$r, [string[]]$cores, [float[]]$pos) {
  $b = New-Object System.Drawing.Drawing2D.LinearGradientBrush ((New-Object System.Drawing.RectangleF $r.X, ($r.Y - 1), $r.Width, ($r.Height + 2))), ([System.Drawing.Color]::Black), ([System.Drawing.Color]::White), 90
  $cb = New-Object System.Drawing.Drawing2D.ColorBlend
  $cb.Colors = @($cores | ForEach-Object { Cor $_ }); $cb.Positions = $pos
  $b.InterpolationColors = $cb
  $b
}
function Mover($path, [float]$dx, [float]$dy) {
  $c = $path.Clone(); $m = New-Object System.Drawing.Drawing2D.Matrix; $m.Translate($dx, $dy); $c.Transform($m); $c
}

# ---------------- Opção 1: pixel 8-bit (letras desenhadas pixel a pixel) ----------------
function Opcao1 {
  $gl = @{
    'A' = @('.####.','##..##','##..##','##..##','######','##..##','##..##','##..##')
    'R' = @('#####.','##..##','##..##','#####.','####..','##.##.','##..##','##..##')
    'C' = @('.####.','##..##','##....','##....','##....','##....','##..##','.####.')
    'D' = @('####..','##.##.','##..##','##..##','##..##','##..##','##.##.','####..')
    'I' = @('####','.##.','.##.','.##.','.##.','.##.','.##.','####')
  }
  $acento = @('...##.','..##..')
  $letras = 'A','R','C','Á','D','I','A'
  $cel = 20; $topo = 2; $celulas = New-Object System.Collections.ArrayList; $cx = 0
  foreach ($l in $letras) {
    $base = if ($l -eq 'Á') { 'A' } else { $l }
    $gly = $gl[$base]
    for ($y = 0; $y -lt 8; $y++) { for ($x = 0; $x -lt $gly[$y].Length; $x++) { if ($gly[$y][$x] -eq '#') { [void]$celulas.Add(@(($cx + $x), ($y + $topo))) } } }
    if ($l -eq 'Á') { for ($y = 0; $y -lt 2; $y++) { for ($x = 0; $x -lt 6; $x++) { if ($acento[$y][$x] -eq '#') { [void]$celulas.Add(@(($cx + $x), $y)) } } } }
    $cx += $gly[0].Length + 1
  }
  $W = ($cx + 3) * $cel + 80; $H = 15 * $cel + 60
  $t = Tela $W $H; $bmp = $t[0]; $g = $t[1]
  $g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::None
  $ox = 40; $oy = 30; $o = 6
  $faixas = @('FFF27A','FFF27A','FFD23F','FFB02E','FF8A2A','FF5E3A','F23D6B','D02A86','D02A86','D02A86')
  # sombra 3D em dois degraus
  foreach ($d in 2, 1) {
    $cor = if ($d -eq 2) { '23104A' } else { '4A2390' }
    $pinc = New-Object System.Drawing.SolidBrush (Cor $cor)
    foreach ($c in $celulas) { $g.FillRectangle($pinc, $ox + ($c[0] + $d * 0.5) * $cel - $o, $oy + ($c[1] + $d * 0.5) * $cel - $o, $cel + 2 * $o, $cel + 2 * $o) }
  }
  $contorno = New-Object System.Drawing.SolidBrush (Cor '140A26')
  foreach ($c in $celulas) { $g.FillRectangle($contorno, $ox + $c[0] * $cel - $o, $oy + $c[1] * $cel - $o, $cel + 2 * $o, $cel + 2 * $o) }
  foreach ($c in $celulas) {
    $g.FillRectangle((New-Object System.Drawing.SolidBrush (Cor $faixas[$c[1]])), $ox + $c[0] * $cel, $oy + $c[1] * $cel, $cel, $cel)
    # brilho de pixel no canto
    $g.FillRectangle((New-Object System.Drawing.SolidBrush (Cor 'FFFFFF' 70)), $ox + $c[0] * $cel, $oy + $c[1] * $cel, $cel, 4)
  }
  # estrelinhas em pixel
  $branco = New-Object System.Drawing.SolidBrush (Cor 'FFFFFF')
  foreach ($e in @(@(($cx + 1), 1), @(-1, 9))) {
    $ex = $ox + $e[0] * $cel; $ey = $oy + $e[1] * $cel; $p = 8
    $g.FillRectangle($branco, $ex + $p, $ey, $p, 3 * $p); $g.FillRectangle($branco, $ex, $ey + $p, 3 * $p, $p)
  }
  # legenda em fonte de 3x5 pixels
  $mini = @{
    'C'=@('###','#..','#..','#..','###'); 'O'=@('###','#.#','#.#','#.#','###'); 'N'=@('#..#','##.#','#.##','#..#','#..#')
    'S'=@('###','#..','###','..#','###'); 'L'=@('#..','#..','#..','#..','###'); 'E'=@('###','#..','##.','#..','###')
    'R'=@('##.','#.#','##.','#.#','#.#'); 'T'=@('###','.#.','.#.','.#.','.#.'); 'Ô'=@('###','#.#','#.#','#.#','###'); ' '=@('...','...','...','...','...')
  }
  $pc = 8; $lx = 0; $sub = $SUB.ToCharArray(); $largSub = 0; foreach ($ch in $sub) { $largSub += ($mini[[string]$ch][0].Length + 1) * $pc }
  $sx = $ox + (($cx - 1) * $cel - $largSub) / 2; $sy = $oy + 11 * $cel + 20
  $ciano = New-Object System.Drawing.SolidBrush (Cor '7FE7FF'); $escuro = New-Object System.Drawing.SolidBrush (Cor '140A26')
  foreach ($ch in $sub) {
    $m = $mini[[string]$ch]
    for ($y = 0; $y -lt 5; $y++) { for ($x = 0; $x -lt $m[$y].Length; $x++) { if ($m[$y][$x] -eq '#') {
      $g.FillRectangle($escuro, $sx + ($lx + $x) * $pc - 3, $sy + $y * $pc - 3, $pc + 6, $pc + 6) } } }
    if ([string]$ch -eq 'Ô') { foreach ($q in @(@(1,-3), @(0,-2), @(2,-2))) { $g.FillRectangle($escuro, $sx + ($lx + $q[0]) * $pc - 3, $sy + $q[1] * $pc - 3, $pc + 6, $pc + 6) } }
    $lx += $m[0].Length + 1
  }
  $lx = 0
  foreach ($ch in $sub) {
    $m = $mini[[string]$ch]
    for ($y = 0; $y -lt 5; $y++) { for ($x = 0; $x -lt $m[$y].Length; $x++) { if ($m[$y][$x] -eq '#') { $g.FillRectangle($ciano, $sx + ($lx + $x) * $pc, $sy + $y * $pc, $pc, $pc) } } }
    if ([string]$ch -eq 'Ô') { foreach ($q in @(@(1,-3), @(0,-2), @(2,-2))) { $g.FillRectangle($ciano, $sx + ($lx + $q[0]) * $pc, $sy + $q[1] * $pc, $pc, $pc) } }
    $lx += $m[0].Length + 1
  }
  Gravar $bmp $g 'opcao-1.png'
}

# ---------------- Opção 2: letreiro neon de fliperama ----------------
function Opcao2 {
  $t = Tela 1400 560; $bmp = $t[0]; $g = $t[1]
  $p = Texto $NOME 'Brush Script MT' ([System.Drawing.FontStyle]::Regular) 300 90 20
  foreach ($c in @(@(54,10), @(38,18), @(26,32), @(16,60), @(10,120))) { $g.DrawPath((Caneta 'FF2E97' $c[1] $c[0]), $p) }
  $g.DrawPath((Caneta 'FF7CC4' 255 7), $p)
  $g.DrawPath((Caneta 'FFE6F4' 255 3), $p)
  # legenda e traços em neon azul
  $s = Texto $SUB 'Bahnschrift' ([System.Drawing.FontStyle]::Bold) 64 0 0
  $b = $s.GetBounds(); $sx = (1400 - $b.Width) / 2 - $b.X; $sy = 400 - $b.Y
  $s = Mover $s $sx $sy
  $linhas = New-Object System.Drawing.Drawing2D.GraphicsPath
  $ly = 400 + $b.Height / 2
  $linhas.AddLine([float]150, [float]$ly, [float]($sx + $b.X - 40), [float]$ly); $linhas.StartFigure()
  $linhas.AddLine([float]($sx + $b.X + $b.Width + 40), [float]$ly, [float]1250, [float]$ly)
  foreach ($c in @(@(34,14), @(22,28), @(13,60), @(8,110))) { $g.DrawPath((Caneta '29C8FF' $c[1] $c[0]), $s); $g.DrawPath((Caneta '29C8FF' $c[1] $c[0]), $linhas) }
  $g.FillPath((New-Object System.Drawing.SolidBrush (Cor 'DDF8FF')), $s)
  $g.DrawPath((Caneta 'BFF2FF' 255 4), $linhas)
  Gravar $bmp $g 'opcao-2.png'
}

# ---------------- Opção 3: cromado anos 80 com sol listrado ----------------
function Opcao3 {
  $t = Tela 1500 640; $bmp = $t[0]; $g = $t[1]
  # sol listrado atrás
  $sol = New-Object System.Drawing.Drawing2D.GraphicsPath; $sol.AddEllipse(530, 20, 440, 440)
  $g.SetClip($sol); $g.FillPath((Gradiente (New-Object System.Drawing.RectangleF 530, 20, 440, 440) @('FFE45C','FF9A3C','FF3E8A','B02AA8') @(0, 0.4, 0.75, 1)), $sol)
  $g.CompositingMode = [System.Drawing.Drawing2D.CompositingMode]::SourceCopy
  $limpa = New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::Transparent)
  for ($i = 0; $i -lt 7; $i++) { $g.FillRectangle($limpa, 500, 250 + $i * 32 + $i * $i, 520, 4 + $i * 2) }
  $g.CompositingMode = [System.Drawing.Drawing2D.CompositingMode]::SourceOver
  $g.ResetClip()
  # letras cromadas inclinadas
  $p = Texto $MAIUS 'Impact' ([System.Drawing.FontStyle]::Regular) 260 0 0
  $m = New-Object System.Drawing.Drawing2D.Matrix; $m.Shear(-0.22, 0); $p.Transform($m)
  $b = $p.GetBounds(); $p = Mover $p ((1500 - $b.Width) / 2 - $b.X) (110 - $b.Y)
  $b = $p.GetBounds()
  $g.DrawPath((Caneta '1B1035' 255 26), $p)
  $g.FillPath((Gradiente $b @('F4FBFF','A9D4F5','4F86C6','1E2C5A','5B3A1E','C98A3E','FFE6A0') @(0, 0.25, 0.47, 0.5, 0.53, 0.75, 1)), $p)
  $g.DrawPath((Caneta 'FFFFFF' 200 3), $p)
  # brilho em estrela
  $bx = $b.X + $b.Width - 70; $by = $b.Y + 14
  $est = New-Object System.Drawing.Drawing2D.GraphicsPath
  $est.AddPolygon(@((New-Object System.Drawing.PointF $bx, ($by - 34)), (New-Object System.Drawing.PointF ($bx + 6), ($by - 6)), (New-Object System.Drawing.PointF ($bx + 34), $by), (New-Object System.Drawing.PointF ($bx + 6), ($by + 6)), (New-Object System.Drawing.PointF $bx, ($by + 34)), (New-Object System.Drawing.PointF ($bx - 6), ($by + 6)), (New-Object System.Drawing.PointF ($bx - 34), $by), (New-Object System.Drawing.PointF ($bx - 6), ($by - 6))))
  $g.FillPath((New-Object System.Drawing.SolidBrush (Cor 'FFFFFF')), $est)
  # legenda manuscrita rosa
  $s = Texto 'Console Retrô' 'Brush Script MT' ([System.Drawing.FontStyle]::Regular) 112 0 0
  $m = New-Object System.Drawing.Drawing2D.Matrix; $m.Rotate(-5); $s.Transform($m)
  $sb = $s.GetBounds(); $s = Mover $s (($b.X + $b.Width) - $sb.Width - $sb.X - 20) (($b.Y + $b.Height) - 28 - $sb.Y)
  $g.DrawPath((Caneta '1B1035' 255 18), $s)
  $g.DrawPath((Caneta 'FFFFFF' 255 7), $s)
  $g.FillPath((New-Object System.Drawing.SolidBrush (Cor 'FF3E8A')), $s)
  Gravar $bmp $g 'opcao-3.png'
}

# ---------------- Opção 4: título 16-bit com relevo e faixa ----------------
function Opcao4 {
  $t = Tela 1500 640; $bmp = $t[0]; $g = $t[1]
  $p = Texto $MAIUS 'Arial Black' ([System.Drawing.FontStyle]::Regular) 210 0 0
  $b = $p.GetBounds(); $p = Mover $p ((1500 - $b.Width) / 2 - $b.X - 10) (60 - $b.Y)
  $b = $p.GetBounds(); $prof = 16
  for ($i = $prof; $i -ge 0; $i--) { $g.DrawPath((Caneta '1A0A14' 255 18), (Mover $p ($i * 0.8) $i)) }
  for ($i = $prof; $i -ge 1; $i--) {
    $k = $i / $prof; $r = [int](196 - 90 * $k); $gg = [int](42 - 20 * $k); $bb = [int](42 - 10 * $k)
    $g.FillPath((New-Object System.Drawing.SolidBrush ([System.Drawing.Color]::FromArgb(255, $r, $gg, $bb))), (Mover $p ($i * 0.8) $i))
  }
  $g.FillPath((Gradiente $b @('FFFBD0','FFE23F','FFB000','FF6A00') @(0, 0.3, 0.65, 1)), $p)
  $g.DrawPath((Caneta 'FFFFFF' 150 3), (Mover $p -1 -2))
  # faixa azul com a legenda
  $fy = $b.Y + $b.Height + $prof + 22; $fh = 92; $fx = $b.X + 70; $fw = $b.Width - 140
  $pontas = New-Object System.Drawing.SolidBrush (Cor '1B2C8C'); $borda = Caneta '0E0A24' 255 8
  foreach ($lado in 0, 1) {
    $x0 = if ($lado -eq 0) { $fx - 70 } else { $fx + $fw - 30 }
    $ponta = @((New-Object System.Drawing.PointF $x0, ($fy + 20)), (New-Object System.Drawing.PointF ($x0 + 100), ($fy + 20)), (New-Object System.Drawing.PointF ($x0 + 100), ($fy + $fh + 20)), (New-Object System.Drawing.PointF $x0, ($fy + $fh + 20)))
    if ($lado -eq 0) { $ponta += (New-Object System.Drawing.PointF ($x0 + 34), ($fy + 20 + $fh / 2)) } else { $ponta = @($ponta[0], $ponta[1], (New-Object System.Drawing.PointF ($x0 + 66), ($fy + 20 + $fh / 2)), $ponta[2], $ponta[3]) }
    $g.FillPolygon($pontas, $ponta); $g.DrawPolygon($borda, $ponta)
  }
  $faixa = New-Object System.Drawing.RectangleF $fx, $fy, $fw, $fh
  $g.FillRectangle((Gradiente $faixa @('4F7BFF','2B4BD8','1E36A8') @(0, 0.5, 1)), $faixa)
  $g.DrawRectangle($borda, $fx, $fy, $fw, $fh)
  $s = Texto $SUB 'Arial Black' ([System.Drawing.FontStyle]::Regular) 58 0 0
  $sb = $s.GetBounds(); $s = Mover $s ($fx + ($fw - $sb.Width) / 2 - $sb.X) ($fy + ($fh - $sb.Height) / 2 - $sb.Y)
  $g.DrawPath((Caneta '0E0A24' 255 8), $s)
  $g.FillPath((New-Object System.Drawing.SolidBrush (Cor 'FFFFFF')), $s)
  Gravar $bmp $g 'opcao-4.png'
}

Write-Host "Gerando em $saida"
Opcao1; Opcao2; Opcao3; Opcao4
