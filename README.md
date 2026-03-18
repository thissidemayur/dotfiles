# dotfiles

Personal development environment for Fedora Linux — built by Mayur (thissidemayur).

Zsh + Oh-My-Zsh + Powerlevel10k on top of a layered shell architecture that works across any machine in under 2 minutes.

---

## Quick Start

```bash
git clone https://github.com/thissidemayur/dotfiles ~/dotfiles
cd ~/dotfiles
chmod +x install.sh
./install.sh
source ~/.zshrc
```

That's it. Your full environment is restored.

---

## What This Does

- Symlinks all config files so git tracks every change you make
- Loads shell config in the correct dependency order every time
- Lazy-loads slow tools (NVM, Rust) so terminal startup stays fast
- Guards every tool file — missing tools skip silently, nothing breaks
- Works on any fresh Fedora machine with one command

---

## Repository Structure

```
dotfiles/
├── install.sh                  ← run once on any new machine
├── README.md                   ← you are here
│
├── docs/
│   ├── INSTALL.md              ← complete tool installation guide
│   ├── ALIASES.md              ← every alias and function with examples
│   └── TOOLS.md                ← tool landscape and priority guide
│
├── scripts/
│   └── total_installed_software_check.sh  ← scan all installed tools
│
├── shell/
│   ├── zshrc                   ← zsh only: OMZ, p10k, setopt, zoxide, fzf
│   ├── bashrc                  ← bash only: system defaults, guards
│   ├── commonshell.sh          ← bridge: sources all layers in correct order
│   │
│   └── config/
│       ├── env.sh              ← layer 1: exports and PATH variables
│       ├── functions.sh        ← layer 2: reusable shell functions
│       ├── aliases.sh          ← layer 3: all aliases grouped by category
│       ├── paths.sh            ← layer 4: directory map and cd shortcuts
│       │
│       └── tools/              ← layer 5: one file per tool
│           ├── nvm.sh          ← Node Version Manager (lazy loaded)
│           ├── rust.sh         ← Cargo environment and dev aliases
│           ├── golang.sh       ← Go PATH and workflow aliases
│           ├── docker.sh       ← Docker aliases and functions
│           ├── podman.sh       ← Podman aliases
│           ├── python.sh       ← Python venv workflow
│           ├── postgres.sh     ← PostgreSQL client aliases
│           ├── aws.sh          ← AWS CLI and profile switching
│           ├── terraform.sh    ← Terraform workflow aliases
│           ├── tmux.sh         ← Session management functions
│           ├── llm.sh          ← Custom LLM CLI integration
│           ├── node.sh         ← Node global tools (autocannon, clinic)
│           ├── c.sh            ← C/C++ compiler aliases
│           ├── foundry.sh      ← Solidity/blockchain tools
│           ├── act.sh          ← GitHub Actions local runner
│           └── php.sh          ← PHP/Herd Lite
│
├── git/
│   └── gitconfig               ← delta pager, aliases, user settings
│
└── tmux/
    └── tmux.conf               ← session layouts
```

---

## Scripts

| Script | Purpose | Usage |
|---|---|---|
| `scripts/bootstrap.sh` | Install full dev environment on any machine | `bash scripts/bootstrap.sh` |
| `scripts/total_installed_software_check.sh` | Scan all installed tools | `bash scripts/total_installed_software_check.sh` |

### Bootstrap on a New Machine

**Linux (Fedora/RHEL/Ubuntu/Debian/Arch):**

```bash
curl -fsSL https://raw.githubusercontent.com/thissidemayur/dotfiles/main/scripts/bootstrap.sh | bash
```

**macOS:**

```bash
curl -fsSL https://raw.githubusercontent.com/thissidemayur/dotfiles/main/scripts/bootstrap.sh | bash
```

Supports `--minimal` (core tools only) and `--full` (everything including OMZ, Node globals, AWS).


---

## Architecture

Two principles run through everything here.

**Architecture 1 — The Bridge**
Both `.zshrc` and `.bashrc` source a single shared file `.commonshell.sh`. One change propagates to both shells instantly.

**Architecture 2 — Layered Config**
Everything inside `.config/shell/` is split by responsibility. Each file has one job and one reason to change.

```
.zshrc / .bashrc
     │
     └── .commonshell.sh
              │
              ├── env.sh        exports first — everything references these
              ├── functions.sh  functions second — aliases may call these
              ├── aliases.sh    aliases third — safely calls functions
              ├── paths.sh      directory map — references $HOME from env.sh
              └── tools/*.sh    last — heaviest, nothing depends on these
```

The load order is not arbitrary. Each layer depends on the one before it. Swap the order and things break silently — which is exactly what happened in the original `commonshell.sh` before this architecture.

---

## Symlinks Created by install.sh

| Symlink | Points To |
|---|---|
| `~/.zshrc` | `~/dotfiles/shell/zshrc` |
| `~/.bashrc` | `~/dotfiles/shell/bashrc` |
| `~/.commonshell.sh` | `~/dotfiles/shell/commonshell.sh` |
| `~/.config/shell/` | `~/dotfiles/shell/config/` |
| `~/.gitconfig` | `~/dotfiles/git/gitconfig` |
| `~/.tmux.conf` | `~/dotfiles/tmux/tmux.conf` |

When you edit `~/.zshrc` you are editing `~/dotfiles/shell/zshrc`. Git sees the change automatically.

---

## Adding New Config

| Task | File to edit |
|---|---|
| New environment variable | `shell/config/env.sh` |
| New shell function | `shell/config/functions.sh` |
| New alias | `shell/config/aliases.sh` |
| New project directory shortcut | `shell/config/paths.sh` |
| New tool integration | `shell/config/tools/newtool.sh` |
| Git settings | `git/gitconfig` |
| Tmux layout | `tmux/tmux.conf` |

**Rule: never add anything directly to `commonshell.sh`** — it is a loader only.

### New Tool File Template

Drop a file in `shell/config/tools/` — it loads automatically on next shell start, no other changes needed:

```bash
# tools/mytool.sh
command -v mytool > /dev/null 2>&1 || return 0   # guard first

alias mt='mytool'
alias mtv='mytool --version'
```

The loop in `commonshell.sh` picks it up automatically.

---

## Quick Edit Aliases

From any directory, these open config files directly in your editor:

```bash
ezsh          # edit .zshrc
ebash         # edit .bashrc
ecommon       # edit .commonshell.sh
eenv          # edit env.sh
ealiases      # edit aliases.sh
efunctions    # edit functions.sh
epaths        # edit paths.sh
egit          # edit gitconfig
dots          # cd into dotfiles repo
```

---

## Updating

```bash
cd ~/dotfiles
git pull origin main
source ~/.zshrc
```

Symlinks mean pulled changes are live immediately after sourcing.

---

## On a New Machine

```bash
# 1. Clone
git clone https://github.com/thissidemayur/dotfiles ~/dotfiles

# 2. Install symlinks
cd ~/dotfiles && chmod +x install.sh && ./install.sh

# 3. Install tools
# See docs/INSTALL.md for the complete guide

# 4. Reload
source ~/.zshrc

# 5. Verify
sysinfo
```

See [docs/INSTALL.md](docs/INSTALL.md) for the full tool installation guide.

---

## References

- [docs/INSTALL.md](docs/INSTALL.md) — complete installation guide for all tools
- [docs/ALIASES.md](docs/ALIASES.md) — every alias and function with examples
- [docs/TOOLS.md](docs/TOOLS.md) — tool landscape, what each tool does, install priority
- [scripts/total_installed_software_check.sh](scripts/total_installed_software_check.sh) — scan all installed software on any machine

---

## System

Built on: Fedora 42 / Intel i5-12500H / NVIDIA RTX 3050 / 16GB RAM
Shell: Zsh 5.9 + Oh-My-Zsh + Powerlevel10k
