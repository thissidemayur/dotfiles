# dotfiles

Personal development environment for Fedora Linux — shell config, tool integrations, and automation scripts built with Architecture 2 inside Architecture 1.

**Stack:** Zsh + Oh-My-Zsh + Powerlevel10k + layered shell config

---

## Quick Start (New Machine)
```bash
git clone https://github.com/thissidemayur/dotfiles ~/dotfiles
cd ~/dotfiles
chmod +x install.sh
./install.sh
source ~/.zshrc
```

Done. Your full environment is restored.

---

## What Gets Installed

`install.sh` creates these symlinks:

| Symlink | Points To |
|---|---|
| `~/.zshrc` | `~/dotfiles/shell/zshrc` |
| `~/.bashrc` | `~/dotfiles/shell/bashrc` |
| `~/.commonshell.sh` | `~/dotfiles/shell/commonshell.sh` |
| `~/.config/shell/` | `~/dotfiles/shell/config/` |
| `~/.gitconfig` | `~/dotfiles/git/gitconfig` |
| `~/.tmux.conf` | `~/dotfiles/tmux/tmux.conf` |

---

## Architecture
```
dotfiles/
├── install.sh                  ← run once on any new machine
├── README.md
├── TOOLS.md                    ← tools installation guide
├── ALIASES.md                  ← quick reference for all aliases
│
├── shell/
│   ├── zshrc                   ← zsh only: OMZ, p10k, setopt, zoxide, fzf
│   ├── bashrc                  ← bash only: system defaults, guards
│   ├── commonshell.sh          ← bridge: sources all layers in order
│   │
│   └── config/                 ← Architecture 2 — layered config
│       ├── env.sh              ← layer 1: exports, PATH variables
│       ├── functions.sh        ← layer 2: reusable functions
│       ├── aliases.sh          ← layer 3: all aliases
│       ├── paths.sh            ← layer 4: directory map + cd shortcuts
│       │
│       └── tools/              ← layer 5: one file per tool
│           ├── nvm.sh          ← Node (lazy loaded)
│           ├── rust.sh         ← Cargo environment
│           ├── golang.sh       ← Go PATH + aliases
│           ├── docker.sh       ← Docker aliases + functions
│           ├── podman.sh       ← Podman aliases
│           ├── python.sh       ← Python venv workflow
│           ├── postgres.sh     ← PostgreSQL client aliases
│           ├── aws.sh          ← AWS CLI + profile switching
│           ├── terraform.sh    ← Terraform workflow aliases
│           ├── tmux.sh         ← Session management
│           ├── llm.sh          ← Custom LLM CLI integration
│           ├── node.sh         ← Node global tools
│           ├── c.sh            ← C/C++ compiler aliases
│           ├── foundry.sh      ← Solidity/blockchain tools
│           ├── act.sh          ← GitHub Actions local runner
│           └── php.sh          ← PHP/Herd Lite
│
├── git/
│   └── gitconfig               ← delta pager, aliases, user settings
│
└── tmux/
    └── tmux.conf               ← session layouts (add later)
```

### Load Order
```
Terminal starts
     │
     ▼
.zshrc / .bashrc
     │
     └── sources .commonshell.sh
              │
              ├── env.sh        (1st — exports)
              ├── functions.sh  (2nd — functions)
              ├── aliases.sh    (3rd — aliases)
              ├── paths.sh      (4th — directories)
              └── tools/*.sh    (5th — heavy tools)
```

Each layer loads after the one it depends on. Tools load last because nothing else depends on them at startup.

---

## Adding New Config

| I want to... | Edit this file |
|---|---|
| Add a new alias | `shell/config/aliases.sh` |
| Add a new function | `shell/config/functions.sh` |
| Add an environment variable | `shell/config/env.sh` |
| Add a project directory | `shell/config/paths.sh` |
| Add a new tool | `shell/config/tools/newtool.sh` |
| Change git settings | `git/gitconfig` |

**Never add things directly to `commonshell.sh`** — it is a loader only.

---

## Quick Edit Aliases

These aliases open config files directly from anywhere:
```bash
ezsh        # edit .zshrc
ebash       # edit .bashrc
ecommon     # edit .commonshell.sh
eenv        # edit env.sh
ealiases    # edit aliases.sh
efunctions  # edit functions.sh
epaths      # edit paths.sh
egit        # edit gitconfig
dots        # cd into dotfiles repo
```

---

## Requirements

- Fedora Linux (tested on Fedora 42/43)
- Zsh + Oh-My-Zsh + Powerlevel10k
- Git

### Install Core Tools
```bash
sudo dnf install -y \
  zsh git neovim tmux fzf \
  eza bat fd-find ripgrep \
  jq tldr git-delta lazygit \
  btop podman docker terraform

cargo install du-dust xh
```

See `TOOLS.md` for the complete tool installation guide.

---

## Updating
```bash
cd ~/dotfiles
git pull origin main
source ~/.zshrc
```

Because everything is symlinked, pulling updates are live immediately after sourcing.

---

## New Tool File Template

Drop a new file in `shell/config/tools/` — it loads automatically:
```bash
cat > ~/dotfiles/shell/config/tools/mytool.sh << 'TOOL'
# ========================
# tools/mytool.sh — Tool Name
# ========================
# PURPOSE : What this tool does
# ========================

command -v mytool > /dev/null 2>&1 || return 0

alias mt='mytool'
alias mtv='mytool --version'
TOOL
```

No changes to `commonshell.sh` needed — the loop picks it up automatically.
