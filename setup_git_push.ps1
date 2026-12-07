<# 
.SYNOPSIS
    Configura Git, cria commit inicial e sobe BAthena para GitHub
.NOTES
    Execute como Administrador se precisar instalar Git
#>

param(
    [string]$GitHubUser = "euocarlosvasques",
    [string]$GitName = "Carlos Vasques",
    [string]$GitEmail = "guineofc@gmail.com",
    [string]$RepoName = "BAthena"
)

$ErrorActionPreference = 'Stop'
$ProjectPath = "C:\Users\Carlos Vasques\Documents\Projeto Padrão\brAthena"

Write-Host "=== BAthena Git Setup ===" -ForegroundColor Cyan
Write-Host "Usuario GitHub: $GitHubUser" -ForegroundColor Green
Write-Host "Nome: $GitName" -ForegroundColor Green
Write-Host "Email: $GitEmail" -ForegroundColor Green
Write-Host "Repo: $RepoName" -ForegroundColor Green
Write-Host ""

# 1. Verifica/Instala Git
Write-Host "1. Verificando Git..." -ForegroundColor Yellow
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "   Git nao encontrado. Instalando via Chocolatey..." -ForegroundColor Yellow
    
    if (-not (Get-Command choco -ErrorAction SilentlyContinue)) {
        Write-Host "   Instalando Chocolatey..." -ForegroundColor Yellow
        Set-ExecutionPolicy Bypass -Scope Process -Force
        [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072
        iex ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
    }
    
    choco install git -y --params "/GitAndUnixToolsOnPath /NoAutoCrlf"
    $env:PATH = [System.Environment]::GetEnvironmentVariable("PATH","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("PATH","User")
    Write-Host "   Git instalado!" -ForegroundColor Green
} else {
    Write-Host "   Git ja instalado: $(git --version)" -ForegroundColor Green
}

# 2. Configura Git
Write-Host "`n2. Configurando Git..." -ForegroundColor Yellow
git config --global user.name "$GitName"
git config --global user.email "$GitEmail"
git config --global init.defaultBranch main
git config --global core.autocrlf input
Write-Host "   Configurado: $GitName <$GitEmail>" -ForegroundColor Green

# 3. Inicializa repo
Write-Host "`n3. Inicializando repositorio..." -ForegroundColor Yellow
Set-Location $ProjectPath

if (-not (Test-Path ".git")) {
    git init
    Write-Host "   Repositorio inicializado!" -ForegroundColor Green
} else {
    Write-Host "   Repositorio ja existe" -ForegroundColor Yellow
}

# 4. Verifica .gitignore
Write-Host "`n4. Verificando .gitignore..." -ForegroundColor Yellow
if (-not (Test-Path ".gitignore")) {
    Write-Warning "   .gitignore nao encontrado!"
} else {
    Write-Host "   .gitignore OK" -ForegroundColor Green
}

# 5. Adiciona arquivos
Write-Host "`n5. Adicionando arquivos..." -ForegroundColor Yellow
git add .
Write-Host "   Arquivos staged" -ForegroundColor Green

# 6. Commit inicial
Write-Host "`n6. Criando commit inicial..." -ForegroundColor Yellow
$commitMsg = @"
BAthena: Initial commit - 4-model Brazilian Ragnarok Emulator

## Models
- OldTimes: Classic Pre-Renewal (99/50, NO Transcendent)
- Pre-RE: Transitional with Transcendent + Extended (150/70)
- RE: Renewal Modern (175/60/70, All jobs including 3rd/4th/Extended/Summoner)
- Evolutivo: Seasonal runtime switching via @season command

## Features
- 100% Portuguese Brazil localization (messages, configs, MOTD, GM help)
- BAthena branding (renamed from brAthena/rAthena)
- Build system: CMake with ENABLE_PRERE, ENABLE_SEASONAL options
- Seasonal system: runtime era switching (OldTimes -> Pre-RE -> RE -> Custom)
- Translation tools: auto-translate NPCs (1138 files) and configs (5853 files)
- Brazilian rates: 10x EXP/Drop, 1% cards, PT-BR timezone

## Structure
- src/: C++ core with seasonal system
- models/oldtimes/: True Classic (Ep 1-10)
- models/pre-re/: Transitional (Ep 11-13)
- models/re/: Renewal Modern
- models/evolutivo/: Seasonal Evolutionary
- tools/: Python/PS1 translation automation
- docs/: README_BRATHENA.md, BRASIL_PTBR.md, model READMEs
"@

git commit -m "$commitMsg"
Write-Host "   Commit criado!" -ForegroundColor Green

# 7. Remote e Push
Write-Host "`n7. Configurando remote GitHub..." -ForegroundColor Yellow
$remoteUrl = "https://github.com/$GitHubUser/$RepoName.git"

if (git remote get-url origin 2>$null) {
    git remote set-url origin $remoteUrl
} else {
    git remote add origin $remoteUrl
}
Write-Host "   Remote: $remoteUrl" -ForegroundColor Green

Write-Host "`n8. Enviando para GitHub..." -ForegroundColor Yellow
Write-Host "   ATENCAO: Se pedir login, use seu Personal Access Token (nao senha)" -ForegroundColor Yellow
Write-Host "   Token precisa de permissao: repo (Full control of private repositories)" -ForegroundColor Yellow

try {
    git push -u origin main
    Write-Host "`nSUCESSO! Projeto enviado para GitHub!" -ForegroundColor Green
    Write-Host "Link: https://github.com/$GitHubUser/$RepoName" -ForegroundColor Cyan
} catch {
    Write-Host "`nErro no push. Verifique:" -ForegroundColor Red
    Write-Host "   1. Repo criado em: https://github.com/new" -ForegroundColor Gray
    Write-Host "   2. Nome: $RepoName (Publico ou Privado)" -ForegroundColor Gray
    Write-Host "   3. NAO marque 'Add README', 'Add .gitignore', 'Choose license'" -ForegroundColor Gray
    Write-Host "   4. Token pessoal com permissao 'repo'" -ForegroundColor Gray
    Write-Host "`n   Para tentar novamente:" -ForegroundColor Yellow
    Write-Host "   git push -u origin main" -ForegroundColor Gray
}

Write-Host "`n=== FIM ===" -ForegroundColor Cyan