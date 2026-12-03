# Arcádia — passo 2c da chegada do aparelho: confere o backup ANTES de gravar o Arcádia por cima do cartão original.
# Decisão do usuário (03/12/2026): o cartão de 64 GB que veio no aparelho pode receber o Arcádia, desde que exista a
# imagem inteira dele (passo 2b) e ela confira. Este script lê a imagem salva em D: (não o cartão), recalcula o SHA-256
# e compara com o .sha256 gravado no passo 2b. Não precisa de administrador e não altera nada.
# Uso: powershell -ExecutionPolicy Bypass -File "D:\Adube Sistemas\Console de Jogo\console-retro-os\ferramentas\aparelho\2c-conferir-backup.ps1"
param([string]$Imagem)
$ErrorActionPreference = 'Stop'
$backups = 'D:\Adube Sistemas\Console de Jogo\backups'
$pasta = Join-Path $backups 'cartao-original'

if (-not $Imagem) {
    $ultima = Get-ChildItem $pasta -File -Filter 'x2pro-original-*.img' -ErrorAction SilentlyContinue | Sort-Object Name -Descending | Select-Object -First 1
    if (-not $ultima) { throw 'Imagem do cartão original não encontrada em backups\cartao-original. Rode antes o passo 2b (2-imagem-do-cartao.ps1).' }
    $Imagem = $ultima.FullName
}
if (-not (Test-Path "$Imagem.sha256")) { throw "Falta $Imagem.sha256 (o passo 2b não terminou). NÃO grave o cartão original." }
$esperado = ((Get-Content "$Imagem.sha256" -TotalCount 1) -split '\s+')[0].ToLower()

$tam = (Get-Item $Imagem).Length
Write-Host ("==> Conferindo {0} ({1:N1} GB). Leva alguns minutos..." -f $Imagem, ($tam / 1GB))
$calc = (Get-FileHash $Imagem -Algorithm SHA256).Hash.ToLower()

$ok = $true
if ($calc -ne $esperado) { $ok = $false; Write-Host "   [FALHOU] SHA-256 da imagem: $calc (esperado $esperado)" -ForegroundColor Red }
else { Write-Host "   [OK] SHA-256 da imagem confere ($calc)" -ForegroundColor Green }

$boot = Get-ChildItem $pasta -Directory -Filter 'boot-*' -ErrorAction SilentlyContinue | Sort-Object Name -Descending | Select-Object -First 1
if ($boot -and (Test-Path "$($boot.FullName)\dtb.img")) { Write-Host "   [OK] dtb.img do original em $($boot.Name)" -ForegroundColor Green }
else { $ok = $false; Write-Host '   [FALHOU] dtb.img do original não encontrado (rode o passo 2a, 1-copiar-boot-e-roms.ps1)' -ForegroundColor Red }

$roms = Join-Path $backups 'roms-original'
$nRoms = @(Get-ChildItem $roms -Recurse -File -ErrorAction SilentlyContinue).Count
if ($nRoms -gt 0) { Write-Host "   [OK] cópia das roms: $nRoms arquivos em backups\roms-original" -ForegroundColor Green }
else { Write-Host '   [AVISO] backups\roms-original vazio: as roms continuam dentro da imagem e podem ser extraídas dela depois.' -ForegroundColor Yellow }

if (-not $ok) { throw 'Backup incompleto ou corrompido. NÃO grave o Arcádia no cartão original.' }
"Backup conferido em $(Get-Date -Format 'dd/MM/yyyy HH:mm') (horário de Brasília): $(Split-Path $Imagem -Leaf) SHA-256 $calc" |
    Set-Content -Encoding UTF8 (Join-Path $pasta 'backup-conferido.txt')
Write-Host ''
Write-Host 'PODE GRAVAR: o backup do cartão original está completo e confere.' -ForegroundColor Green
Write-Host 'Recomendado antes: guardar uma segunda cópia de backups\cartao-original fora do PC (HD externo ou nuvem).'
