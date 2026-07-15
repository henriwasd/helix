# 🧬 Helix Configuration

Minhas configurações personalizadas do editor [Helix](https://helix-editor.com/), estruturadas para facilitar a sincronização automática entre múltiplos computadores (Windows, Linux e macOS).

Inclui suporte a:
* Números de linha relativos.
* Atalhos avançados (como `Space + *` para busca global).
* Suporte nativo a formatação automática via Prettier em projetos Node.js (offline).
* Suporte a linting automático via ESLint LSP com Auto-Fix ao salvar.

---

## 🚀 Instalação Rápida e Automatizada

Estes scripts instalarão o Helix, Git, Node.js, Ripgrep, FD e clonarão as configurações no diretório correto de forma automatizada.

### No Windows (PowerShell)
Execute o comando abaixo no terminal como administrador:
```powershell
powershell -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/henriwasd/helix/master/setup.ps1 | iex"
```
*(Ou clone o repositório e execute o arquivo `setup.bat` clicando duas vezes).*

### No Linux / macOS (Bash)
Execute o comando abaixo no terminal:
```bash
curl -fsSL https://raw.githubusercontent.com/henriwasd/helix/master/setup.sh | bash
```

---

## 🛠️ Instalação Manual

Se preferir fazer a instalação manualmente:

1. Instale o **Helix**, **Node.js** (LTS) e **Git** em sua máquina.
2. Clone este repositório no diretório de configuração do Helix correspondente ao seu sistema operacional:
   * **Windows:** `%AppData%\helix\`
     ```bash
     git clone https://github.com/henriwasd/helix.git "$env:APPDATA/helix"
     ```
   * **Linux/macOS:** `~/.config/helix/`
     ```bash
     git clone https://github.com/henriwasd/helix.git ~/.config/helix
     ```

---

## 📂 Estrutura de Arquivos

* `config.toml`: Configurações de comportamento gerais do editor (temas, cursores, atalhos).
* `languages.toml`: Configuração global de LSPs, formatadores e regras para linguagens.
* `setup.ps1` / `setup.bat`: Scripts de automatização de dependências para Windows.
* `setup.sh`: Script de automatização de dependências para Linux.
