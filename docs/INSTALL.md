# Installation Guide

Complete guide to installing every tool in this dotfiles setup on Fedora 42/43.

---

## Prerequisites

Fedora ships with bash. First switch to zsh:

```bash
sudo dnf install -y zsh
chsh -s $(which zsh)
# log out and back in
```

---

## Step 1 — Oh-My-Zsh and Powerlevel10k

```bash
# Oh-My-Zsh
sh -c "$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"

# Powerlevel10k theme
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git \
  ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k

# Required plugins
git clone https://github.com/zsh-users/zsh-autosuggestions \
  ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autosuggestions

git clone https://github.com/zsh-users/zsh-syntax-highlighting \
  ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting

git clone https://github.com/hlissner/zsh-autopair \
  ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/plugins/zsh-autopair
```

---

## Step 2 — Core Shell Tools

```bash
sudo dnf install -y \
  git neovim tmux \
  fzf eza bat fd-find ripgrep \
  jq tldr git-delta lazygit btop \
  zoxide
```

Cargo-based tools (install Rust first — see Step 4):

```bash
cargo install du-dust xh
```

---

## Step 3 — Dotfiles

```bash
git clone https://github.com/thissidemayur/dotfiles ~/dotfiles
cd ~/dotfiles
chmod +x install.sh
./install.sh
source ~/.zshrc
```

---

## Step 4 — Language Runtimes

### Rust

```bash
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
source ~/.cargo/env
rustc --version
cargo --version
```

### Node (via NVM)

```bash
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
# restart terminal, then:
nvm install --lts
nvm use --lts
node --version
```

### Go

```bash
# Download from https://go.dev/dl/ then:
sudo tar -C /usr/local -xzf go*.linux-amd64.tar.gz
go version
```

### Bun

```bash
curl -fsSL https://bun.sh/install | bash
bun --version
```

### Python (already on Fedora)

```bash
sudo dnf install -y python3 python3-pip
python3 --version
pip3 --version
```

### C / C++

```bash
sudo dnf install -y gcc g++ cmake valgrind gdb
gcc --version
g++ --version
```

---

## Step 5 — Databases

### PostgreSQL

```bash
sudo dnf install -y postgresql postgresql-server
sudo postgresql-setup --initdb
sudo systemctl enable --now postgresql
psql --version
```

### Redis

```bash
sudo dnf install -y redis
sudo systemctl enable --now redis
redis-cli ping   # should return PONG
```

---

## Step 6 — Containers

### Docker

```bash
sudo dnf install -y docker
sudo systemctl enable --now docker
sudo usermod -aG docker $USER
# log out and back in, then:
docker --version
```

### Podman (already on Fedora)

```bash
podman --version
```

---

## Step 7 — DevOps Tools

### AWS CLI

```bash
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o awscliv2.zip
unzip awscliv2.zip
sudo ./aws/install
aws --version
aws configure   # enter your credentials
```

### Terraform

```bash
sudo dnf install -y terraform
terraform --version
```

### kubectl

```bash
sudo dnf install -y kubectl
kubectl version --client
```

### Helm

```bash
curl https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash
helm version
```

### act (GitHub Actions locally)

```bash
sudo dnf install -y act
act --version
```

---

## Step 8 — Node Global Tools

```bash
npm install -g \
  autocannon \
  clinic \
  dotenv-cli \
  pnpm \
  typescript \
  @goreleaser/goreleaser \
  @openai/codex
```

---

## Step 9 — Foundry (Blockchain)

```bash
curl -L https://foundry.paradigm.xyz | bash
foundryup
forge --version
cast --version
anvil --version
```

---

## Step 10 — PHP / Herd Lite

Install Laravel Herd Lite from: <https://herd.laravel.com/linux>

---

## Verification

After all installations, run:

```bash
# Check your full system
sysinfo

# Check PATH is clean (no duplicates)
path

# Scan all installed software
bash ~/dotfiles/scripts/total_installed_software_check.sh

# Test key tools
ll              # eza with icons
z --version     # zoxide
delta --version # git diff pager
lazygit         # TUI git client
```

---

## Troubleshooting

**Tool not found after install**

```bash
path            # check if the tool's bin dir is in PATH
source ~/.zshrc # reload config
```

**Config not loading**

```bash
ls -la ~/.zshrc ~/.commonshell.sh ~/.config/shell
# all should show symlinks (lrwxrwxrwx with ->)
# if not, run: cd ~/dotfiles && ./install.sh
```

**Tool file not activating**

```bash
# Check the guard at top of the tool file
# command -v toolname > /dev/null 2>&1 || return 0
# The tool must be installed for the file to activate
```
