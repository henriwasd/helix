# Setup script for Helix Custom Configuration on Windows
# Runs via: powershell -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/henriwasd/helix/master/setup.ps1 | iex"

$ErrorActionPreference = "Stop"

Write-Host "=============================================" -ForegroundColor Cyan
Write-Host "     Helix Complete Setup & Dependencies     " -ForegroundColor Cyan
Write-Host "=============================================" -ForegroundColor Cyan

$HelixDir = Join-Path $env:APPDATA "helix"

# 1. Check and Install Git
Write-Host "`n[1/5] Verificando Git..." -ForegroundColor Yellow
if (Get-Command git -ErrorAction SilentlyContinue) {
    Write-Host "Git ja esta instalado." -ForegroundColor Green
} else {
    Write-Host "Git nao encontrado! Instalando Git via winget..." -ForegroundColor Cyan
    try {
        winget install -e --id Git.Git --accept-package-agreements --accept-source-agreements
        Write-Host "Git instalado com sucesso!" -ForegroundColor Green
    } catch {
        Write-Error "Nao foi possivel instalar o Git automaticamente. Instale o Git manualmente e execute este script novamente."
    }
}

# 2. Clone or Pull Configuration
if (Test-Path $HelixDir) {
    if (Test-Path (Join-Path $HelixDir ".git")) {
        Write-Host "`n[2/5] Configuracao existente detectada. Atualizando com 'git pull'..." -ForegroundColor Yellow
        Push-Location $HelixDir
        try {
            git pull
            Write-Host "Configuracao atualizada com sucesso!" -ForegroundColor Green
        } catch {
            Write-Warning "Falha ao executar 'git pull'. Verifique se ha alteracoes locais pendentes."
        }
        Pop-Location
    } else {
        Write-Warning "`n[2/5] A pasta $HelixDir ja existe, mas nao e um repositorio git. Pulando clonagem/atualizacao."
    }
} else {
    Write-Host "`n[2/5] Clonando repositorio de configuracao..." -ForegroundColor Yellow
    try {
        git clone https://github.com/henriwasd/helix.git $HelixDir
        Write-Host "Repositorio clonado com sucesso em $HelixDir!" -ForegroundColor Green
    } catch {
        Write-Error "Falha ao clonar o repositorio."
    }
}

# 3. Check and Install Helix
Write-Host "`n[3/5] Verificando Helix (hx)..." -ForegroundColor Yellow
if (Get-Command hx -ErrorAction SilentlyContinue) {
    Write-Host "Helix (hx) ja esta instalado." -ForegroundColor Green
} else {
    Write-Host "Helix nao encontrado. Instalando via winget..." -ForegroundColor Cyan
    try {
        winget install -e --id Helix.Helix --accept-package-agreements --accept-source-agreements
        Write-Host "Helix instalado com sucesso!" -ForegroundColor Green
    } catch {
        Write-Warning "Nao foi possivel instalar o Helix via winget."
    }
}

# 4. Check and Install Node.js (necessario para rodar LSPs via npx/npm)
Write-Host "`n[4/5] Verificando Node.js (necessario para LSPs e formatadores)..." -ForegroundColor Yellow
if (Get-Command node -ErrorAction SilentlyContinue) {
    Write-Host "Node.js ja esta instalado." -ForegroundColor Green
} else {
    Write-Host "Node.js nao encontrado. Instalando versao LTS..." -ForegroundColor Cyan
    try {
        winget install -e --id OpenJS.NodeJS.LTS --accept-package-agreements --accept-source-agreements
        Write-Host "Node.js instalado com sucesso!" -ForegroundColor Green
    } catch {
        Write-Warning "Falha ao instalar Node.js."
    }
}

# 5. Check and Install Ripgrep e FD-find
Write-Host "`n[5/5] Verificando Ripgrep e FD..." -ForegroundColor Yellow
if (Get-Command rg -ErrorAction SilentlyContinue) {
    Write-Host "Ripgrep (rg) ja esta instalado." -ForegroundColor Green
} else {
    try {
        winget install -e --id BurntSushi.ripgrep.MSVC --accept-package-agreements --accept-source-agreements
        Write-Host "Ripgrep instalado com sucesso!" -ForegroundColor Green
    } catch {
        Write-Warning "Falha ao instalar Ripgrep."
    }
}
if (Get-Command fd -ErrorAction SilentlyContinue) {
    Write-Host "FD (fd) ja esta instalado." -ForegroundColor Green
} else {
    try {
        winget install -e --id sharkdp.fd --accept-package-agreements --accept-source-agreements
        Write-Host "FD instalado com sucesso!" -ForegroundColor Green
    } catch {
        Write-Warning "Falha ao instalar FD."
    }
}

Write-Host "`n=============================================" -ForegroundColor Green
Write-Host "           Configuracao Concluida!           " -ForegroundColor Green
Write-Host "=============================================" -ForegroundColor Green
Write-Host "Para aplicar todas as alteracoes de PATH do Windows:" -ForegroundColor Yellow
Write-Host "1. FECHE E REABRA o seu terminal." -ForegroundColor Yellow
Write-Host "2. Execute o comando: hx ." -ForegroundColor Yellow
Write-Host "=============================================" -ForegroundColor Green
