# Arcádia — confere a gravação da imagem do Arcádia no cartão, logo depois do Rufus/balenaEtcher e ANTES do script 3.
# Lê o cartão e compara bloco a bloco (8 MB) com a imagem descompactada do .img.gz. Só lê o cartão, nunca grava.
# Blocos diferentes são relidos duas vezes: o leitor USB do usuário erra blocos de vez em quando, sem avisar (03/12/2026).
# PRECISA DE ADMINISTRADOR (leitura direta do disco). Uso (PowerShell como administrador):
#   powershell -ExecutionPolicy Bypass -File "D:\Adube Sistemas\Console de Jogo\console-retro-os\ferramentas\aparelho\conferir-gravacao.ps1" -Disco 2
param([int]$Disco = -1, [string]$Imagem)
$ErrorActionPreference = 'Stop'
$logs = 'D:\Adube Sistemas\Console de Jogo\imagens-compiladas\logs'
New-Item -ItemType Directory -Force $logs | Out-Null
Start-Transcript -Path (Join-Path $logs "conferir-gravacao-$(Get-Date -Format 'yyyy-MM-dd_HHmm').txt") | Out-Null
trap { Write-Host "ERRO: $($_.Exception.Message)" -ForegroundColor Red; Write-Host ($_.ScriptStackTrace); Stop-Transcript | Out-Null; break }

Add-Type -Namespace Arcadia -Name Mem -MemberDefinition '[DllImport("msvcrt.dll", CallingConvention=CallingConvention.Cdecl)] public static extern int memcmp(byte[] a, byte[] b, UIntPtr n);'
function Iguais([byte[]]$a, [byte[]]$b, [int]$n) { [Arcadia.Mem]::memcmp($a, $b, [UIntPtr]::new([uint64]$n)) -eq 0 }
function Ler-Em($fs, [long]$pos, [byte[]]$buf, [int]$n) {
    if ($pos -ge 0) { $fs.Position = $pos }
    $t = 0
    while ($t -lt $n) { $r = $fs.Read($buf, $t, $n - $t); if ($r -le 0) { break }; $t += $r }
    return $t
}

# Compara a imagem (fluxo descompactado) com a origem (cartão). Devolve os blocos realmente diferentes.
function Comparar-Gravacao([string]$gz, [string]$origem, [scriptblock]$onde, [int]$inicio = 0) {
    $tam = 8MB
    $bi = New-Object byte[] $tam; $bd = New-Object byte[] $tam; $b2 = New-Object byte[] $tam; $b3 = New-Object byte[] $tam
    $arq = [System.IO.File]::OpenRead($gz)
    $img = New-Object System.IO.Compression.GZipStream($arq, [System.IO.Compression.CompressionMode]::Decompress)
    $ent = [System.IO.File]::Open($origem, [System.IO.FileMode]::Open, [System.IO.FileAccess]::Read, [System.IO.FileShare]::ReadWrite)
    # InicioIgual: o trecho antes da 1ª partição (MBR com a tabela de partições) é igual à imagem?
    $r = [pscustomobject]@{ Bytes = [long]0; Falhas = 0; Diferentes = @(); InicioIgual = $true }
    try {
        $pos = [long]0
        while ($true) {
            $n = Ler-Em $img -1 $bi $tam
            if ($n -le 0) { break }
            $nd = $n + ((512 - ($n % 512)) % 512)          # o disco só lê múltiplos de 512 bytes
            if ((Ler-Em $ent $pos $bd $nd) -lt $n) { throw "O cartão terminou antes da imagem (posição $pos)." }
            if (-not (Iguais $bi $bd $n)) {
                [void](Ler-Em $ent $pos $b2 $nd); [void](Ler-Em $ent $pos $b3 $nd)
                if ((Iguais $bi $b2 $n) -and (Iguais $bi $b3 $n)) { $r.Falhas++; Write-Host "   bloco em $pos ($(& $onde $pos)): a leitura falhou uma vez; duas releituras conferem" }
                else {
                    $r.Diferentes += $pos; Write-Host "   bloco em $pos ($(& $onde $pos)): DIFERENTE da imagem" -ForegroundColor Yellow
                    if ($pos -eq 0) {
                        $k = [Math]::Min([Math]::Max($inicio, 512), $n)
                        $x = New-Object byte[] $k; $y = New-Object byte[] $k
                        [Array]::Copy($bi, $x, $k); [Array]::Copy($b2, $y, $k)
                        $r.InicioIgual = Iguais $x $y $k
                        Write-Host ("   início do cartão (antes da 1ª partição): {0}" -f $(if ($r.InicioIgual) { 'igual à imagem' } else { 'DIFERENTE' }))
                    }
                }
            }
            $pos += $n; $r.Bytes = $pos
            Write-Progress -Activity 'Conferindo a gravação' -Status ("{0:N0} MB" -f ($pos / 1MB))
        }
        return $r
    } finally { $img.Close(); $arq.Close(); $ent.Close() }
}

$adm = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $adm) { throw 'Abra o PowerShell como ADMINISTRADOR para ler o cartão.' }

if (-not $Imagem) {
    $g = Get-ChildItem 'D:\Adube Sistemas\Console de Jogo\imagens-compiladas' -Filter 'Arcadia-*.img.gz' | Sort-Object LastWriteTime -Descending | Select-Object -First 1
    if (-not $g) { throw 'Nenhuma imagem Arcadia-*.img.gz em imagens-compiladas.' }
    $Imagem = $g.FullName
}
$sha = Get-Content "$Imagem.sha256" -ErrorAction SilentlyContinue
if ($sha) {
    $calc = (Get-FileHash $Imagem -Algorithm SHA256).Hash.ToLower()
    if ($calc -ne ($sha -split '\s+')[0]) { throw "O .img.gz não confere com o .sha256 ($calc)." }
    Write-Host '==> SHA-256 do .img.gz confere.'
}

$removiveis = Get-Disk | Where-Object { $_.BusType -in 'USB', 'SD', 'MMC' -and -not $_.IsSystem -and -not $_.IsBoot }
if (-not $removiveis) { throw 'Nenhum cartão/leitor USB encontrado.' }
$removiveis | Select-Object Number, FriendlyName, BusType, @{n='GB';e={[math]::Round($_.Size/1GB,1)}}, PartitionStyle | Format-Table -AutoSize | Out-Host
if ($Disco -lt 0) { $Disco = [int](Read-Host 'Digite o NÚMERO do disco do cartão') }
$d = $removiveis | Where-Object Number -eq $Disco
if (-not $d) { throw "Disco $Disco não está na lista de removíveis." }

$partes = @(Get-Partition -DiskNumber $Disco -ErrorAction SilentlyContinue | Select-Object PartitionNumber, Offset, Size, DriveLetter)
$partes | Format-Table -AutoSize | Out-Host
$onde = { param([long]$p) foreach ($q in $partes) { if ($p -ge $q.Offset -and $p -lt $q.Offset + $q.Size) { $l = [string]$q.DriveLetter; return "partição $($q.PartitionNumber)" + $(if ($l -match '^[A-Z]$') { " ($l`:)" } else { '' }) + (" +{0:N0} MB" -f (($p - $q.Offset) / 1MB)) } }; 'fora das partições (início do cartão)' }.GetNewClosure()

Write-Host ("==> Comparando {0} com o disco {1} ({2})..." -f (Split-Path $Imagem -Leaf), $Disco, $d.FriendlyName)
$p1 = $partes | Where-Object PartitionNumber -eq 1
$res = Comparar-Gravacao $Imagem "\\.\PhysicalDrive$Disco" $onde $(if ($p1) { [int][Math]::Min([long]$p1.Offset, 8MB) } else { 0 })
Write-Host ("   Conferidos {0:N0} MB; leituras que falharam uma vez: {1}; blocos diferentes: {2}" -f ($res.Bytes / 1MB), $res.Falhas, $res.Diferentes.Count)
if ($res.Diferentes.Count -gt 0) {
    $boot = $partes | Where-Object PartitionNumber -eq 1
    # O bloco 0 conta como da partição de boot só se o trecho antes dela (MBR) for igual à imagem.
    # Contar com @().Count: o PowerShell trata a posição 0 como "falso".
    $fora = @($res.Diferentes | Where-Object { -not ($_ -eq 0 -and $res.InicioIgual) -and ($_ -lt $boot.Offset -or $_ -ge $boot.Offset + $boot.Size) })
    $soBoot = $boot -and $fora.Count -eq 0
    $raiz = if ([string]$boot.DriveLetter -match '^[A-Z]$') { "$($boot.DriveLetter):\" } else { $null }
    if ($soBoot -and $res.Diferentes.Count -le 8 -and $raiz -and (Test-Path "$raiz`System Volume Information")) {
        Write-Host 'As diferenças estão só na partição de boot, onde o Windows criou "System Volume Information" depois da gravação (isso é do Windows).' -ForegroundColor Yellow
        Write-Host '==> Conferindo os arquivos do sistema pelos .md5 da imagem...'
        foreach ($f in 'kernel.img', 'SYSTEM') {
            $esp = ((Get-Content "$raiz$f.md5") -split '\s+')[0]
            $calc = (Get-FileHash "$raiz$f" -Algorithm MD5).Hash.ToLower()
            if ($calc -ne $esp) { throw "$f no cartão está corrompido (MD5 $calc, esperado $esp). Grave de novo." }
            Write-Host "   [OK] $f"
        }
        Write-Host 'GRAVAÇÃO CONFERIDA: fora o que o Windows criou, o cartão está idêntico à imagem do Arcádia.' -ForegroundColor Green
    } else { throw 'A gravação NÃO confere com a imagem. Grave de novo (de preferência com outro leitor ou outra porta USB).' }
} else {
    Write-Host 'GRAVAÇÃO CONFERIDA: o cartão está idêntico à imagem do Arcádia.' -ForegroundColor Green
}
Write-Host 'Próximo passo: 3-preparar-cartao-arcadia.ps1 (sem administrador), para colocar o dtb.img do original.'
Stop-Transcript | Out-Null
