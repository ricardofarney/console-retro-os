# Roda um script .sh no console do Arcádia via SSH e guarda a saída num log.
# Com a chave de chave\ (instalar-chave.ps1) entra sem senha; sem ela, você digita a senha root
# quando o ssh pedir (fica em docs/SENHAS-LOCAIS.md).
# Uso: .\rodar-no-console.ps1 -Script .\diagnostico-controle.sh [-Console 192.168.1.8]
# Padrão: "arcadia" = pela rede Tailscale (ssh-config), de qualquer rede; "arcadia-local" = pelo nome, em casa.
param(
    [Parameter(Mandatory = $true)][string]$Script,
    [string]$Console = 'arcadia'
)
$ErrorActionPreference = 'Stop'
$scriptPath = (Resolve-Path $Script).Path
$log = Join-Path $PSScriptRoot ('logs\' + [IO.Path]::GetFileNameWithoutExtension($scriptPath) + '-' + (Get-Date -Format 'yyyy-MM-dd_HHmmss') + '.log')
New-Item -ItemType Directory -Force (Split-Path $log) | Out-Null
$conteudo = [IO.File]::ReadAllText($scriptPath) -replace "`r`n", "`n"
# O script vai dentro do próprio comando, com printf e escapes octais (o console não tem base64):
# a entrada do ssh fica livre para a senha
$sb = New-Object Text.StringBuilder
foreach ($byte in [Text.Encoding]::UTF8.GetBytes($conteudo)) {
    $ch = [char]$byte
    if ($byte -lt 128 -and ($ch -match '[A-Za-z0-9 ]')) { [void]$sb.Append($ch) }
    else { [void]$sb.Append('\' + [Convert]::ToString($byte, 8).PadLeft(3, '0')) }
}
$octal = $sb.ToString()
Write-Host "Conectando em root@$Console." -ForegroundColor Cyan
$ErrorActionPreference = 'Continue'   # avisos do ssh vão para stderr e não são erro
$chave = Join-Path $PSScriptRoot 'chave\arcadia_ed25519'
$config = Join-Path $PSScriptRoot 'ssh-config'
$destino = "root@$Console"
$opChave = @(); if ($Console -like 'arcadia*' -and (Test-Path $chave)) { $opChave = @('-F', $config); $destino = $Console }   # pelo nome, com a chave
elseif (Test-Path $chave) { $opChave = @('-i', $chave, '-o', 'StrictHostKeyChecking=accept-new') }   # IP informado, com a chave (instalar-chave.ps1)
else { Write-Host "Digite a senha root e aperte Enter (nada aparece enquanto digita; colar com botão direito também funciona)." -ForegroundColor Cyan }
ssh @opChave $destino "printf '$octal' > /tmp/arcadia-remoto.sh && sh /tmp/arcadia-remoto.sh; rm -f /tmp/arcadia-remoto.sh" | Tee-Object -FilePath $log
Write-Host "`nSaída guardada em: $log" -ForegroundColor Green
