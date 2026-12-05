# Instala a chave SSH do Arcádia no console. Você digita a senha root UMA vez;
# depois disso o acesso pela rede local entra sem senha (só com esta chave).
# Para desfazer: apagar /storage/.ssh/authorized_keys no console.
# Uso: .\instalar-chave.ps1 [-Console 192.168.1.8]
param([string]$Console = '192.168.1.8')
$chave = Join-Path $PSScriptRoot 'chave\arcadia_ed25519'
if (-not (Test-Path "$chave.pub")) { Write-Host "Não achei $chave.pub" -ForegroundColor Red; exit 1 }
$pub = (Get-Content "$chave.pub" -Raw).Trim()
$cmd = "mkdir -p /storage/.ssh && chmod 700 /storage/.ssh && touch /storage/.ssh/authorized_keys && " +
       "(grep -qxF '$pub' /storage/.ssh/authorized_keys || echo '$pub' >> /storage/.ssh/authorized_keys) && " +
       "chmod 600 /storage/.ssh/authorized_keys && echo CHAVE-INSTALADA"
Write-Host "Conectando em root@$Console." -ForegroundColor Cyan
Write-Host "Digite a senha root e aperte Enter (nada aparece enquanto digita; colar com botão direito também funciona)." -ForegroundColor Cyan
ssh -o StrictHostKeyChecking=accept-new "root@$Console" $cmd
Write-Host "`nTestando a entrada sem senha..." -ForegroundColor Cyan
$r = ssh -i $chave -o BatchMode=yes -o ConnectTimeout=8 "root@$Console" "echo OK-SEM-SENHA; hostname"
if ($r -match 'OK-SEM-SENHA') { Write-Host "Pronto: acesso sem senha funcionando ($($r[-1]))." -ForegroundColor Green }
else { Write-Host "O teste sem senha falhou. Me mande o que apareceu acima." -ForegroundColor Red }
