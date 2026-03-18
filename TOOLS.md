# Tools Installation Guide

Complete guide to installing every tool in this dotfiles setup on Fedora.

---

## Core Shell Tools

Install everything in one shot:
```bash
sudo dnf install -y \
  zsh git neovim tmux \
  fzf eza bat fd-find ripgrep \
  jq tldr git-delta lazygit btop \
  podman docker terraform \
  postgresql python3 python3-pip \
  gcc g++ cmake valgrind
```

Cargo-based tools (requires Rust):
```bash
cargo install du-dust xh
```

---

## Oh-My-Zsh + Powerlevel10k
```bash
# Oh-My-Zsh
sh -c "$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# Powerlevel10k theme
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git \
  ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k

# Plugins
git clone https://github.com/zsh-users/zsh-autosuggestions \
  ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autosuggestions

git clone https://github.com/zsh-users/zsh-syntax-highlighting \
  ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting

git clone https://github.com/hlissner/zsh-autopair \
  ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autopair
```

---

## Language Runtimes

### Rust
```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
source ~/.cargo/env
```

### Node (via NVM)
```bash
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
nvm install --lts
nvm use --lts
```

### Go
```bash
# Download latest from https://go.dev/dl/
sudo tar -C /usr/local -xzf go*.linux-amd64.tar.gz
```

### Bun
```bash
curl -fsSL https://bun.sh/install | bash
```

### Python (already on Fedora)
```bash
sudo dnf install -y python3 python3-pip python3-venv
```

---

## DevOps Tools

### AWS CLI
```bash
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o awscliv2.zip
unzip awscliv2.zip
sudo ./aws/install
```

### kubectl
```bash
sudo dnf install -y kubectl
```

### Helm
```bash
curl https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash
```

### act (GitHub Actions locally)
```bash
sudo dnf install -y act
# or
curl https://raw.githubusercontent.com/nektos/act/master/install.sh | sudo bash
```

---

## AI / LLM Tools

### Ollama
```bash
curl -fsSL https://ollama.com/install.sh | sh
ollama pull llama3.2:3b
```

### Your Custom LLM CLI
```bash
# Binary already at /usr/local/bin/llm
# Source at ~/.llm/
```

---

## Verification

After installing everything, run:
```bash
sysinfo    # system overview
path       # check PATH is clean
ll         # eza working with icons
```
