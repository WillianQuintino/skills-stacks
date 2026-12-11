param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$Stack,
    [switch]$Global,
    [switch]$Atualizar,
    [string]$Repo = "WillianQuintino/skills-stacks",
    [string]$Branch = "main"
)

$ErrorActionPreference = "Stop"

$localPath = Join-Path (Split-Path $PSScriptRoot -Parent) "stacks\$Stack.md"
if (Test-Path $localPath) {
    Write-Host "Lendo stack local: $localPath" -ForegroundColor Cyan
    $content = Get-Content $localPath -Raw
} else {
    $url = "https://raw.githubusercontent.com/$Repo/$Branch/stacks/$Stack.md"
    Write-Host "Baixando stack de: $url" -ForegroundColor Cyan
    $content = (Invoke-WebRequest -Uri $url -UseBasicParsing).Content
}

$inSkills = $false
$inExtras = $false
$skills = @()
$extras = @()

foreach ($line in ($content -split "`r?`n")) {
    if ($line -match '^##\s+Skills') { $inSkills = $true; $inExtras = $false; continue }
    if ($line -match '^##\s+Comandos extras') { $inExtras = $true; $inSkills = $false; continue }
    if ($line -match '^##\s+') { $inSkills = $false; $inExtras = $false; continue }

    if ($inSkills -and $line -match '^\s*-\s*`([^`]+)`') {
        $skills += $Matches[1].Trim()
    }
    if ($inExtras -and $line -match '^\s*-\s*`([^`]+)`') {
        $extras += $Matches[1].Trim()
    }
}

$gFlag = if ($Global) { " -g" } else { "" }

foreach ($s in $skills) {
    $cmd = "npx skills add $s$gFlag -y"
    Write-Host "`n>> $cmd" -ForegroundColor Green
    Invoke-Expression $cmd
}

foreach ($c in $extras) {
    Write-Host "`n>> $c" -ForegroundColor Yellow
    Invoke-Expression $c
}

if ($Atualizar) {
    Write-Host "`n>> npx skills update" -ForegroundColor Green
    npx skills update
}

Write-Host "`nStack '$Stack' aplicada com sucesso!" -ForegroundColor Cyan
