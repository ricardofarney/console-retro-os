# Arcádia — passo 2 da chegada do aparelho: imagem INTEIRA do cartão original (somente leitura) + SHA-256.
# PRECISA DE ADMINISTRADOR (leitura direta do disco). O cartão NUNCA é gravado: o disco é aberto só para leitura
# e, durante a leitura, marcado como somente leitura no Windows (para o Windows não mexer nas partições montadas).
# Uso (PowerShell como administrador):
#   powershell -ExecutionPolicy Bypass -File "D:\Adube Sistemas\Console de Jogo\console-retro-os\ferramentas\aparelho\2-imagem-do-cartao.ps1"
# Se as duas leituras derem SHA-256 diferentes, NÃO é preciso começar de novo:
#   ... 2-imagem-do-cartao.ps1 -Disco 2 -Conferir
# lê o cartão uma vez e compara bloco a bloco com a imagem já salva; blocos divergentes são relidos duas vezes
# (releituras iguais entre si e diferentes da imagem corrigem a imagem; releituras diferentes entre si = leitor instável).
param([int]$Disco = -1, [switch]$Conferir)
$ErrorActionPreference = 'Stop'
$destino = 'D:\Adube Sistemas\Console de Jogo\backups\cartao-original'
New-Item -ItemType Directory -Force $destino | Out-Null
# Log em arquivo: o erro fica registrado mesmo se ninguém estiver olhando a janela.
$log = Join-Path $destino "log-imagem-$(Get-Date -Format 'yyyy-MM-dd_HHmm').txt"
Start-Transcript -Path $log | Out-Null
$protegido = $false
function Desproteger { if ($script:protegido) { try { Set-Disk -Number $script:Disco -IsReadOnly $false; Write-Host '==> Proteção contra gravação do cartão retirada.' } catch { Write-Host "   Aviso: não deu para retirar a proteção ($($_.Exception.Message)). Use: Set-Disk -Number $script:Disco -IsReadOnly `$false" -ForegroundColor Yellow }; $script:protegido = $false } }
trap { Write-Host "ERRO: $($_.Exception.Message)" -ForegroundColor Red; Write-Host ($_.ScriptStackTrace); Desproteger; Stop-Transcript | Out-Null; break }

Add-Type -Namespace Arcadia -Name Mem -MemberDefinition '[DllImport("msvcrt.dll", CallingConvention=CallingConvention.Cdecl)] public static extern int memcmp(byte[] a, byte[] b, UIntPtr n);'
function Iguais([byte[]]$a, [byte[]]$b, [int]$n) { [Arcadia.Mem]::memcmp($a, $b, [UIntPtr]::new([uint64]$n)) -eq 0 }
function Ler-Em($fs, [long]$pos, [byte[]]$buf, [int]$n) {
    $fs.Position = $pos; $t = 0
    while ($t -lt $n) { $r = $fs.Read($buf, $t, $n - $t); if ($r -le 0) { break }; $t += $r }
    return $t
}

function Ler-Disco([string]$origem, [long]$tamanho, [string]$saida) {
    $sha = [System.Security.Cryptography.SHA256]::Create()
    $ent = [System.IO.File]::Open($origem, [System.IO.FileMode]::Open, [System.IO.FileAccess]::Read, [System.IO.FileShare]::ReadWrite)
    $sai = if ($saida) { [System.IO.File]::Create($saida) } else { $null }
    $buf = New-Object byte[] (8MB); $lido = [long]0; $ultimo = -1
    try {
        while ($lido -lt $tamanho) {
            $pedir = [int][Math]::Min([long]$buf.Length, $tamanho - $lido)
            $pedir = $pedir - ($pedir % 512); if ($pedir -le 0) { break }
            $r = $ent.Read($buf, 0, $pedir); if ($r -le 0) { break }
            [void]$sha.TransformBlock($buf, 0, $r, $null, 0)
            if ($sai) { $sai.Write($buf, 0, $r) }
            $lido += $r
            $pct = [int](100 * $lido / $tamanho); if ($pct -ne $ultimo) { Write-Progress -Activity 'Lendo o cartão' -Status "$pct%" -PercentComplete $pct; $ultimo = $pct }
        }
        if ($lido -ne $tamanho) { throw "Leitura incompleta: $lido de $tamanho bytes." }
        [void]$sha.TransformFinalBlock($buf, 0, 0)
        return (($sha.Hash | ForEach-Object { $_.ToString('x2') }) -join '')
    } finally { $ent.Close(); if ($sai) { $sai.Close() } }
}

# Compara a origem (cartão) com a imagem salva, bloco a bloco; devolve o SHA-256 da imagem conferida.
function Conferir-Imagem([string]$origem, [string]$imagem, [long]$tamanho, [scriptblock]$onde) {
    $tam = 8MB
    $bd = New-Object byte[] $tam; $bi = New-Object byte[] $tam; $b2 = New-Object byte[] $tam; $b3 = New-Object byte[] $tam
    $sha = [System.Security.Cryptography.SHA256]::Create()
    $ent = [System.IO.File]::Open($origem, [System.IO.FileMode]::Open, [System.IO.FileAccess]::Read, [System.IO.FileShare]::ReadWrite)
    $img = [System.IO.File]::Open($imagem, [System.IO.FileMode]::Open, [System.IO.FileAccess]::ReadWrite, [System.IO.FileShare]::Read)
    $r = [pscustomobject]@{ Hash = ''; Divergentes = 0; Corrigidos = 0; Confirmados = 0; Instaveis = 0 }
    $ultimo = -1
    try {
        for ($pos = [long]0; $pos -lt $tamanho; $pos += $tam) {
            $n = [int][Math]::Min([long]$tam, $tamanho - $pos)
            if ((Ler-Em $ent $pos $bd $n) -ne $n) { throw "Leitura curta do cartão na posição $pos." }
            if ((Ler-Em $img $pos $bi $n) -ne $n) { throw "Leitura curta da imagem na posição $pos." }
            $final = $bi
            if (-not (Iguais $bd $bi $n)) {
                $r.Divergentes++
                [void](Ler-Em $ent $pos $b2 $n); [void](Ler-Em $ent $pos $b3 $n)
                $lugar = & $onde $pos
                if (Iguais $b2 $b3 $n) {
                    if (Iguais $b2 $bi $n) { $r.Confirmados++; Write-Host "   bloco em $pos ($lugar): leitura falhou uma vez; imagem confirmada por duas releituras" }
                    else { $img.Position = $pos; $img.Write($b2, 0, $n); $img.Flush(); $r.Corrigidos++; $final = $b2; Write-Host "   bloco em $pos ($lugar): imagem CORRIGIDA (duas releituras iguais)" }
                } else { $r.Instaveis++; Write-Host "   bloco em $pos ($lugar): INSTÁVEL (as releituras deram resultados diferentes)" -ForegroundColor Yellow }
            }
            [void]$sha.TransformBlock($final, 0, $n, $null, 0)
            $pct = [int](100 * ($pos + $n) / $tamanho); if ($pct -ne $ultimo) { Write-Progress -Activity 'Conferindo o cartão com a imagem' -Status "$pct% (divergentes: $($r.Divergentes))" -PercentComplete $pct; $ultimo = $pct }
        }
        [void]$sha.TransformFinalBlock($bd, 0, 0)
        $r.Hash = (($sha.Hash | ForEach-Object { $_.ToString('x2') }) -join '')
        return $r
    } finally { $ent.Close(); $img.Close() }
}

$adm = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $adm) { throw 'Abra o PowerShell como ADMINISTRADOR para ler o cartão inteiro.' }

$removiveis = Get-Disk | Where-Object { $_.BusType -in 'USB', 'SD', 'MMC' -and -not $_.IsSystem -and -not $_.IsBoot }
if (-not $removiveis) { throw 'Nenhum cartão/leitor USB encontrado.' }
$removiveis | Select-Object Number, FriendlyName, BusType, @{n='GB';e={[math]::Round($_.Size/1GB,1)}}, PartitionStyle | Format-Table -AutoSize | Out-Host
if ($Disco -lt 0) { $Disco = [int](Read-Host 'Digite o NÚMERO do disco do cartão ORIGINAL') }
$d = $removiveis | Where-Object Number -eq $Disco
if (-not $d) { throw "Disco $Disco não está na lista de removíveis." }
if ($d.Size -gt 1TB) { throw 'Disco grande demais para ser um cartão microSD; cancelado por segurança.' }

$nome = "x2pro-original-$(Get-Date -Format 'yyyy-MM-dd').img"
if ($Conferir) {
    $existente = Get-ChildItem $destino -Filter 'x2pro-original-*.img' | Sort-Object LastWriteTime -Descending | Select-Object -First 1
    if (-not $existente) { throw "Não há imagem x2pro-original-*.img em $destino para conferir." }
    $nome = $existente.Name
    if ($existente.Length -ne $d.Size) { throw "A imagem salva tem $($existente.Length) bytes e o cartão $($d.Size); não é a mesma. Rode sem -Conferir." }
} else {
    $livre = (Get-PSDrive D).Free
    if ($livre -lt $d.Size * 1.05) { throw ("Espaço insuficiente em D: (precisa de {0:N1} GB)." -f ($d.Size / 1GB)) }
}
$arquivo = Join-Path $destino $nome
$origem = "\\.\PhysicalDrive$Disco"

if (-not $d.IsReadOnly) {
    try { Set-Disk -Number $Disco -IsReadOnly $true; $protegido = $true; Write-Host '==> Cartão marcado como somente leitura durante o trabalho.' }
    catch { Write-Host "   Aviso: não deu para marcar o cartão como somente leitura ($($_.Exception.Message)). Continuando." -ForegroundColor Yellow }
}

if ($Conferir) {
    $partes = @(Get-Partition -DiskNumber $Disco | Select-Object PartitionNumber, Offset, Size, DriveLetter)
    $onde = { param([long]$p) foreach ($q in $partes) { if ($p -ge $q.Offset -and $p -lt $q.Offset + $q.Size) { $l = [string]$q.DriveLetter; return "partição $($q.PartitionNumber)" + $(if ($l -match '^[A-Z]$') { " ($l`:)" } else { '' }) + (" +{0:N0} MB" -f (($p - $q.Offset) / 1MB)) } }; 'fora das partições (MBR/início do cartão)' }.GetNewClosure()
    Write-Host ("==> Conferindo {0} com {1}, bloco a bloco (uma leitura do cartão)" -f $d.FriendlyName, $arquivo)
    $res = Conferir-Imagem $origem $arquivo $d.Size $onde
    Write-Host ("   Blocos divergentes: {0}  corrigidos na imagem: {1}  imagem confirmada: {2}  instáveis: {3}" -f $res.Divergentes, $res.Corrigidos, $res.Confirmados, $res.Instaveis)
    if ($res.Instaveis -gt 0) { throw "Há $($res.Instaveis) bloco(s) com leitura instável. Troque o leitor de cartão ou a porta USB e rode de novo com -Conferir." }
    $h1 = $res.Hash
    $como = "conferido com uma nova leitura do cartão, bloco a bloco ($($res.Divergentes) bloco(s) divergente(s), $($res.Corrigidos) corrigido(s) na imagem)"
} else {
    Write-Host ("==> Lendo {0} ({1:N1} GB) para {2}" -f $d.FriendlyName, ($d.Size / 1GB), $arquivo)
    $h1 = Ler-Disco $origem $d.Size $arquivo
    Write-Host "   SHA-256 da imagem: $h1"
    Write-Host '==> Conferindo (segunda leitura do cartão)...'
    $h2 = Ler-Disco $origem $d.Size $null
    if ($h1 -ne $h2) { throw "A segunda leitura deu outro SHA-256 ($h2). A imagem foi mantida: rode de novo com -Disco $Disco -Conferir (uma leitura só, compara bloco a bloco)." }
    $como = 'conferido em duas leituras'
}
Desproteger
"$h1  $nome" | Set-Content -Encoding ASCII "$arquivo.sha256"
@("Imagem do cartão original do KINHANK Super Console X2 Pro",
  "Data: $(Get-Date -Format 'dd/MM/yyyy HH:mm') (horário de Brasília)",
  "Leitor: $($d.FriendlyName)  Barramento: $($d.BusType)  Tamanho: $($d.Size) bytes",
  "SHA-256: $h1 ($como)",
  "Para restaurar: balenaEtcher/Rufus/Win32 Disk Imager -> gravar este .img num cartão do mesmo tamanho ou maior.") |
  Set-Content -Encoding UTF8 "$arquivo.txt"
Write-Host "   SHA-256: $h1"
Write-Host "Pronto: $arquivo (+ .sha256 e .txt). Próximo passo: 2c-conferir-backup.ps1 (sem administrador)."
Stop-Transcript | Out-Null
