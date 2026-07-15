#!/bin/bash
# Setup script for Helix Custom Configuration on Unix/Linux
# Runs via: curl -fsSL https://raw.githubusercontent.com/henriwasd/helix/master/setup.sh | bash

set -e

echo "============================================="
echo "     Helix Complete Setup & Dependencies     "
echo "                 (Linux)                     "
echo "============================================="

HELIX_DIR="$HOME/.config/helix"

# 1. Detect Package Manager
if [ -f /etc/debian_version ]; then
    PM="apt"
elif [ -f /etc/arch-release ]; then
    PM="pacman"
elif [ -f /etc/fedora-release ] || [ -f /etc/redhat-release ]; then
    PM="dnf"
else
    PM="unknown"
fi

# 2. Update and Install Base Dependencies
echo -e "\n[1/5] Instalando dependencias base..."
if [ "$PM" = "apt" ]; then
    sudo apt-get update
    sudo apt-get install -y git curl unzip tar ripgrep fd-find nodejs npm build-essential
    if ! command -v fd &> /dev/null; then
        mkdir -p "$HOME/.local/bin"
        ln -sf $(which fdfind) "$HOME/.local/bin/fd"
        if [[ ":$PATH:" != *":$HOME/.local/bin:"* ]]; then
            export PATH="$HOME/.local/bin:$PATH"
            echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"
            echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.zshrc" 2>/dev/null || true
        fi
    fi
elif [ "$PM" = "pacman" ]; then
    sudo pacman -Syu --noconfirm
    sudo pacman -S --noconfirm git curl unzip tar ripgrep fd nodejs npm gcc make
elif [ "$PM" = "dnf" ]; then
    sudo dnf update -y
    sudo dnf install -y git curl unzip tar ripgrep fd-find nodejs npm gcc-c++ make
else
    echo "Gerenciador de pacotes nao suportado automaticamente."
    echo "Certifique-se de instalar manualmente: git curl unzip tar ripgrep fd nodejs npm gcc/g++"
fi

# 3. Clone or Pull Configuration
if [ -d "$HELIX_DIR" ]; then
    if [ -d "$HELIX_DIR/.git" ]; then
        echo -e "\n[2/5] Configuracao existente detectada. Atualizando..."
        cd "$HELIX_DIR"
        git pull || echo "Falha ao rodar git pull. Verifique alteracoes locais."
    else
        echo -e "\n[2/5] Pasta $HELIX_DIR ja existe, mas nao e um repositorio git. Pulando clonagem."
    fi
else
    echo -e "\n[2/5] Clonando configuracao..."
    git clone https://github.com/henriwasd/helix.git "$HELIX_DIR"
fi

# 4. Check and Install Helix
echo -e "\n[3/5] Verificando Helix..."
if ! command -v hx &> /dev/null; then
    echo "Helix nao encontrado. Instalando..."
    if [ "$PM" = "apt" ]; then
        sudo add-apt-repository ppa:maveonair/helix-editor -y
        sudo apt-get update
        sudo apt-get install -y helix
    elif [ "$PM" = "pacman" ]; then
        sudo pacman -S --noconfirm helix
    elif [ "$PM" = "dnf" ]; then
        sudo dnf copr enable varlad/helix -y
        sudo dnf install -y helix
    else
        echo "Por favor, instale o Helix manualmente para sua distro (ex: via cargo ou build from source)."
    fi
else
    echo "Helix ja esta instalado."
fi

# 5. Ensure node and npm are in path
echo -e "\n[4/5] Verificando Node.js e npm..."
if command -v node &> /dev/null && command -v npm &> /dev/null; then
    echo "Node.js e npm prontos."
else
    echo "Aviso: Node.js ou npm nao foram encontrados ou nao estao no PATH."
fi

# 6. Compilador C check
echo -e "\n[5/5] Verificando compilador C para o Treesitter..."
if command -v gcc &> /dev/null || command -v clang &> /dev/null; then
    echo "Compilador C pronto."
else
    echo "Aviso: Nenhum compilador C encontrado. Instale o gcc ou clang."
fi

echo -e "\n============================================="
echo "           Configuracao Concluida!           "
echo "============================================="
echo "Execute o comando: hx ."
echo "============================================="
