# Sincroniza a pasta do agente com o GitHub.
# Uso: sync-github.ps1 pull | push
param([ValidateSet('pull','push')][string]$Mode = 'push')

$ErrorActionPreference = 'Continue'
$repo = Split-Path -Parent $PSScriptRoot
Set-Location $repo

function Write-Msg($text) {
    # Mensagem exibida ao usuario pelo Claude Code (systemMessage)
    @{ systemMessage = $text } | ConvertTo-Json -Compress
}

# Sem remoto configurado: nada a fazer
$remote = git remote 2>$null
if (-not $remote) { exit 0 }

if ($Mode -eq 'pull') {
    $out = git pull --rebase --autostash -q origin main 2>&1
    if ($LASTEXITCODE -ne 0) { Write-Msg "Sync GitHub: falha no pull - $($out -join ' ')" }
    exit 0
}

# push: commit apenas se houver mudancas
git add -A
git diff --cached --quiet
if ($LASTEXITCODE -eq 0) { exit 0 }

$stamp = Get-Date -Format 'yyyy-MM-dd HH:mm'
git commit -q -m "Atualizacao automatica $stamp" 2>&1 | Out-Null
git pull --rebase --autostash -q origin main 2>&1 | Out-Null
$out = git push -q origin main 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Msg "Sync GitHub: commit feito, mas o push falhou - $($out -join ' ')"
} else {
    Write-Msg "Sync GitHub: alteracoes enviadas ($stamp)."
}
exit 0
