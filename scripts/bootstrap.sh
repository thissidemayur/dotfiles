#!/usr/bin/env bash
# ========================
# bootstrap.sh — Development Environment Setup
# ========================
# PURPOSE : Install all development tools on a fresh machine.
#           Detects the OS and uses the correct package manager.
#
# SUPPORTED:
#   Linux  : Fedora/RHEL (dnf), Ubuntu/Debian (apt), Arch (pacman)
#   macOS  : Homebrew
#
# USAGE:
#   bash ~/dotfiles/scripts/bootstrap.sh
#   bash ~/dotfiles/scripts/bootstrap.sh --minimal   (core tools only)
#   bash ~/dotfiles/scripts/bootstrap.sh --full      (everything)
#
# WHAT IT INSTALLS:
#   - Core shell tools (zsh, git, neovim, tmux, fzf, eza, bat etc.)
#   - Language runtimes (Rust, Go, Node via NVM, Python, Bun)
#   - DevOps tools (Docker, Terraform, AWS CLI, kubectl)
#   - Development tools (lazygit, delta, postgres, redis)
#   - Cargo tools (dust, xh, btop)
#   - Node globals (pnpm, typescript, autocannon)
#   - Oh-My-Zsh + Powerlevel10k + plugins
#
# SAFE TO RE-RUN:
#   Already installed tools are skipped automatically.
#   Package managers handle idempotency.
# ========================

set -e

# ========================
# Colors and Helpers
# ========================

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m'

info()    { printf "${BLUE}[info]${NC}  %s\n" "$1"; }
success() { printf "${GREEN}[ok]${NC}    %s\n" "$1"; }
warn()    { printf "${YELLOW}[warn]${NC}  %s\n" "$1"; }
error()   { printf "${RED}[error]${NC} %s\n" "$1"; exit 1; }
section() { printf "\n${BOLD}${CYAN}=== %s ===${NC}\n\n" "$1"; }
skip()    { printf "${YELLOW}[skip]${NC}  %s (already installed)\n" "$1"; }

# Check if command exists
has() { command -v "$1" > /dev/null 2>&1; }

# ========================
# Arguments
# ========================

MODE="full"
for arg in "$@"; do
  case "$arg" in
    --minimal) MODE="minimal" ;;
    --full)    MODE="full"    ;;
  esac
done

info "Bootstrap mode: $MODE"

# ========================
# OS Detection
# ========================

section "Detecting OS"

OS=""
PKG=""

if [ "$(uname)" = "Darwin" ]; then
  OS="macos"
  PKG="brew"
  info "Detected: macOS"
elif [ -f /etc/os-release ]; then
  . /etc/os-release
  case "$ID" in
    fedora)             OS="fedora";  PKG="dnf"    ;;
    rhel|centos|rocky)  OS="rhel";    PKG="dnf"    ;;
    ubuntu|linuxmint)   OS="ubuntu";  PKG="apt"    ;;
    debian)             OS="debian";  PKG="apt"    ;;
    arch|manjaro)       OS="arch";    PKG="pacman" ;;
    *)
      warn "Unknown OS: $ID — attempting dnf fallback"
      OS="unknown"
      PKG="dnf"
      ;;
  esac
  info "Detected: $PRETTY_NAME"
else
  error "Cannot detect OS. Exiting."
fi

# ========================
# macOS: Install Homebrew
# ========================

install_homebrew() {
  if ! has brew; then
    info "Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    # Add brew to PATH for Apple Silicon
    if [ -f /opt/homebrew/bin/brew ]; then
      eval "$(/opt/homebrew/bin/brew shellenv)"
    fi
    success "Homebrew installed"
  else
    skip "Homebrew"
  fi
}

# ========================
# Package Install Wrappers
# ========================
# These functions accept the same logical package name
# and translate to the correct package name per OS.

pkg_install() {
  local pkg="$1"
  info "Installing $pkg..."
  case "$PKG" in
    dnf)    sudo dnf install -y "$pkg" ;;
    apt)    sudo apt-get install -y "$pkg" ;;
    pacman) sudo pacman -S --noconfirm "$pkg" ;;
    brew)   brew install "$pkg" ;;
  esac
  success "$pkg installed"
}

# Install multiple packages at once
pkg_install_all() {
  case "$PKG" in
    dnf)    sudo dnf install -y "$@" ;;
    apt)    sudo apt-get install -y "$@" ;;
    pacman) sudo pacman -S --noconfirm "$@" ;;
    brew)   brew install "$@" ;;
  esac
}

# Update package index
pkg_update() {
  info "Updating package index..."
  case "$PKG" in
    dnf)    sudo dnf check-update -y 2>/dev/null || true ;;
    apt)    sudo apt-get update -y ;;
    pacman) sudo pacman -Sy ;;
    brew)   brew update ;;
  esac
}

# ========================
# macOS Setup
# ========================

setup_macos() {
  section "macOS Setup"
  install_homebrew

  info "Installing Xcode Command Line Tools..."
  xcode-select --install 2>/dev/null || skip "Xcode CLI tools"

  brew update

  section "Core Shell Tools (Homebrew)"
  brew install \
    git neovim tmux zsh \
    fzf eza bat fd ripgrep \
    jq tldr git-delta lazygit btop \
    zoxide wget curl

  section "Development Tools (Homebrew)"
  brew install \
    postgresql@16 redis \
    docker-compose terraform awscli \
    kubectl helm act

  # Docker Desktop on macOS (no native docker daemon)
  if ! has docker; then
    warn "Install Docker Desktop manually: https://www.docker.com/products/docker-desktop"
  fi
}

# ========================
# Fedora / RHEL Setup
# ========================

setup_fedora() {
  section "Fedora/RHEL Setup"
  pkg_update

  section "Core Shell Tools"
  sudo dnf install -y \
    git neovim tmux zsh \
    fzf bat ripgrep \
    jq zoxide \
    util-linux-user curl wget

  # eza — may not be in standard repos on RHEL
  if ! has eza; then
    if sudo dnf install -y eza 2>/dev/null; then
      success "eza installed via dnf"
    else
      warn "eza not in repos — installing via cargo (install Rust first)"
    fi
  else
    skip "eza"
  fi

  # git-delta
  has delta || sudo dnf install -y git-delta || warn "git-delta not in repos — install manually"

  # lazygit
  has lazygit || sudo dnf install -y lazygit || {
    warn "lazygit not in dnf — installing from GitHub..."
    LAZYGIT_VERSION=$(curl -s "https://api.github.com/repos/jesseduffield/lazygit/releases/latest" \
      | grep '"tag_name"' | sed 's/.*"v\([^"]*\)".*/\1/')
    curl -Lo /tmp/lazygit.tar.gz \
      "https://github.com/jesseduffield/lazygit/releases/latest/download/lazygit_${LAZYGIT_VERSION}_Linux_x86_64.tar.gz"
    tar -xzf /tmp/lazygit.tar.gz -C /tmp lazygit
    sudo install /tmp/lazygit /usr/local/bin
    success "lazygit installed from GitHub"
  }

  # tldr
  has tldr || sudo dnf install -y tealdeer || pip3 install --user tldr

  # fd
  has fd || sudo dnf install -y fd-find

  section "Development Tools"
  sudo dnf install -y \
    postgresql postgresql-server \
    python3 python3-pip \
    gcc g++ cmake valgrind gdb \
    terraform

  # Docker
  if ! has docker; then
    info "Installing Docker..."
    sudo dnf install -y docker
    sudo systemctl enable --now docker
    sudo usermod -aG docker "$USER"
    success "Docker installed — log out and back in to use without sudo"
  else
    skip "Docker"
  fi

  # kubectl
  if ! has kubectl; then
    info "Installing kubectl..."
    sudo dnf install -y kubectl 2>/dev/null || {
      curl -LO "https://dl.k8s.io/release/$(curl -sL https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
      sudo install kubectl /usr/local/bin/kubectl
    }
    success "kubectl installed"
  else
    skip "kubectl"
  fi
}

# ========================
# Ubuntu / Debian Setup
# ========================

setup_ubuntu() {
  section "Ubuntu/Debian Setup"
  sudo apt-get update -y
  sudo apt-get install -y \
    git neovim tmux zsh curl wget \
    fzf bat ripgrep fd-find \
    jq zoxide \
    python3 python3-pip \
    gcc g++ cmake valgrind gdb \
    postgresql postgresql-contrib

  # bat on Ubuntu is batcat
  if ! has bat && has batcat; then
    sudo ln -sf /usr/bin/batcat /usr/local/bin/bat
    success "bat symlinked from batcat"
  fi

  # fd on Ubuntu is fdfind
  if ! has fd && has fdfind; then
    sudo ln -sf /usr/bin/fdfind /usr/local/bin/fd
    success "fd symlinked from fdfind"
  fi

  # eza
  if ! has eza; then
    info "Installing eza..."
    sudo mkdir -p /etc/apt/keyrings
    wget -qO- https://raw.githubusercontent.com/eza-community/eza/main/deb.asc \
      | sudo gpg --dearmor -o /etc/apt/keyrings/gierens.gpg
    echo "deb [signed-by=/etc/apt/keyrings/gierens.gpg] http://deb.gierens.de stable main" \
      | sudo tee /etc/apt/sources.list.d/gierens.list
    sudo apt-get update -y
    sudo apt-get install -y eza
    success "eza installed"
  else
    skip "eza"
  fi

  # lazygit
  if ! has lazygit; then
    info "Installing lazygit..."
    LAZYGIT_VERSION=$(curl -s "https://api.github.com/repos/jesseduffield/lazygit/releases/latest" \
      | grep '"tag_name"' | sed 's/.*"v\([^"]*\)".*/\1/')
    curl -Lo /tmp/lazygit.tar.gz \
      "https://github.com/jesseduffield/lazygit/releases/latest/download/lazygit_${LAZYGIT_VERSION}_Linux_x86_64.tar.gz"
    tar -xzf /tmp/lazygit.tar.gz -C /tmp lazygit
    sudo install /tmp/lazygit /usr/local/bin
    success "lazygit installed"
  else
    skip "lazygit"
  fi

  # git-delta
  if ! has delta; then
    info "Installing delta..."
    DELTA_VERSION=$(curl -s "https://api.github.com/repos/dandavison/delta/releases/latest" \
      | grep '"tag_name"' | sed 's/.*"\([^"]*\)".*/\1/')
    curl -Lo /tmp/delta.deb \
      "https://github.com/dandavison/delta/releases/latest/download/git-delta_${DELTA_VERSION}_amd64.deb"
    sudo dpkg -i /tmp/delta.deb
    success "delta installed"
  else
    skip "delta"
  fi

  # tldr
  has tldr || pip3 install --user tldr

  # Docker
  if ! has docker; then
    info "Installing Docker..."
    curl -fsSL https://get.docker.com | sh
    sudo usermod -aG docker "$USER"
    success "Docker installed"
  else
    skip "Docker"
  fi

  # Terraform
  if ! has terraform; then
    info "Installing Terraform..."
    wget -O- https://apt.releases.hashicorp.com/gpg \
      | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
    echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] \
      https://apt.releases.hashicorp.com $(lsb_release -cs) main" \
      | sudo tee /etc/apt/sources.list.d/hashicorp.list
    sudo apt-get update -y
    sudo apt-get install -y terraform
    success "Terraform installed"
  else
    skip "Terraform"
  fi
}

# ========================
# Arch Linux Setup
# ========================

setup_arch() {
  section "Arch Linux Setup"
  sudo pacman -Syu --noconfirm
  sudo pacman -S --noconfirm \
    git neovim tmux zsh curl wget \
    fzf bat ripgrep fd \
    jq zoxide eza lazygit git-delta \
    python python-pip \
    gcc g++ cmake valgrind gdb \
    postgresql docker terraform kubectl \
    btop tldr

  sudo systemctl enable --now docker
  sudo usermod -aG docker "$USER"
}

# ========================
# Language Runtimes (all platforms)
# ========================

install_rust() {
  section "Rust"
  if ! has rustc; then
    info "Installing Rust via rustup..."
    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
    . "$HOME/.cargo/env"
    success "Rust installed: $(rustc --version)"
  else
    skip "Rust ($(rustc --version))"
  fi
}

install_cargo_tools() {
  section "Cargo Tools"
  . "$HOME/.cargo/env" 2>/dev/null || true

  for tool in du-dust xh; do
    if ! has "${tool/du-/}"; then
      info "Installing $tool via cargo..."
      cargo install "$tool"
      success "$tool installed"
    else
      skip "$tool"
    fi
  done
}

install_go() {
  section "Go"
  if ! has go; then
    info "Installing Go..."
    GO_VERSION=$(curl -s https://go.dev/dl/?mode=json | grep -o '"version":"go[^"]*"' | head -1 | cut -d'"' -f4)
    GO_ARCHIVE="${GO_VERSION}.linux-amd64.tar.gz"
    curl -Lo "/tmp/${GO_ARCHIVE}" "https://go.dev/dl/${GO_ARCHIVE}"
    sudo rm -rf /usr/local/go
    sudo tar -C /usr/local -xzf "/tmp/${GO_ARCHIVE}"
    success "Go installed: $GO_VERSION"
    info "Add to PATH: export PATH=\$PATH:/usr/local/go/bin"
  else
    skip "Go ($(go version))"
  fi
}

install_nvm() {
  section "Node via NVM"
  if [ ! -d "$HOME/.nvm" ]; then
    info "Installing NVM..."
    curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
    export NVM_DIR="$HOME/.nvm"
    [ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
    nvm install --lts
    nvm use --lts
    success "Node $(node --version) installed via NVM"
  else
    skip "NVM"
  fi
}

install_bun() {
  section "Bun"
  if ! has bun; then
    info "Installing Bun..."
    curl -fsSL https://bun.sh/install | bash
    success "Bun installed"
  else
    skip "Bun ($(bun --version))"
  fi
}

install_node_globals() {
  section "Node Global Tools"
  export NVM_DIR="$HOME/.nvm"
  [ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"

  has node || { warn "Node not found — skipping npm globals"; return; }

  for pkg in pnpm typescript autocannon clinic dotenv-cli @openai/codex; do
    info "Installing $pkg..."
    npm install -g "$pkg" || warn "Failed to install $pkg"
  done
  success "Node globals installed"
}

install_aws() {
  section "AWS CLI"
  if ! has aws; then
    info "Installing AWS CLI..."
    if [ "$OS" = "macos" ]; then
      brew install awscli
    else
      curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o /tmp/awscliv2.zip
      unzip -q /tmp/awscliv2.zip -d /tmp
      sudo /tmp/aws/install
    fi
    success "AWS CLI installed: $(aws --version)"
  else
    skip "AWS CLI"
  fi
}

# ========================
# Oh-My-Zsh + Powerlevel10k
# ========================

install_omz() {
  section "Oh-My-Zsh"
  if [ ! -d "$HOME/.oh-my-zsh" ]; then
    info "Installing Oh-My-Zsh..."
    sh -c "$(curl -fsSL https://raw.github.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
    success "Oh-My-Zsh installed"
  else
    skip "Oh-My-Zsh"
  fi

  local custom="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

  # Powerlevel10k
  if [ ! -d "$custom/themes/powerlevel10k" ]; then
    info "Installing Powerlevel10k..."
    git clone --depth=1 https://github.com/romkatv/powerlevel10k.git \
      "$custom/themes/powerlevel10k"
    success "Powerlevel10k installed"
  else
    skip "Powerlevel10k"
  fi

  # Plugins
  for plugin in \
    "zsh-users/zsh-autosuggestions" \
    "zsh-users/zsh-syntax-highlighting" \
    "hlissner/zsh-autopair" \
    "zsh-users/zsh-history-substring-search"; do
    name=$(basename "$plugin")
    if [ ! -d "$custom/plugins/$name" ]; then
      info "Installing plugin: $name..."
      git clone --depth=1 "https://github.com/$plugin" "$custom/plugins/$name"
      success "Plugin installed: $name"
    else
      skip "Plugin: $name"
    fi
  done
}

# ========================
# Set Default Shell to Zsh
# ========================

set_zsh_default() {
  section "Default Shell"
  if [ "$SHELL" != "$(which zsh)" ]; then
    info "Setting zsh as default shell..."
    chsh -s "$(which zsh)"
    success "Default shell set to zsh — takes effect on next login"
  else
    skip "Default shell (already zsh)"
  fi
}

# ========================
# Install Dotfiles
# ========================

install_dotfiles() {
  section "Dotfiles"
  if [ ! -d "$HOME/dotfiles" ]; then
    info "Cloning dotfiles..."
    git clone https://github.com/thissidemayur/dotfiles ~/dotfiles
    cd ~/dotfiles
    chmod +x install.sh
    ./install.sh
    success "Dotfiles installed"
  else
    skip "Dotfiles (already cloned)"
    info "To update: cd ~/dotfiles && git pull"
  fi
}

# ========================
# Run Everything
# ========================

section "Starting Bootstrap (mode: $MODE)"
info "This will install your full development environment."
info "Estimated time: 10-20 minutes depending on connection speed."
echo ""

# OS-specific packages
case "$OS" in
  macos)  setup_macos  ;;
  fedora) setup_fedora ;;
  rhel)   setup_fedora ;;
  ubuntu) setup_ubuntu ;;
  debian) setup_ubuntu ;;
  arch)   setup_arch   ;;
  *)      warn "Using dnf fallback for unknown OS" ; setup_fedora ;;
esac

# Language runtimes (all platforms)
install_rust
install_cargo_tools
install_go
install_nvm
install_bun

# Only in full mode
if [ "$MODE" = "full" ]; then
  install_node_globals
  install_aws
  install_omz
fi

# Dotfiles and shell
install_dotfiles
set_zsh_default

# ========================
# Summary
# ========================

section "Bootstrap Complete"

echo ""
success "Your development environment is ready."
echo ""
info "Next steps:"
echo "  1. Log out and back in (for docker group and zsh shell to take effect)"
echo "  2. source ~/.zshrc"
echo "  3. Run: sysinfo"
echo "  4. Configure git: git config --global user.email 'you@email.com'"
echo "  5. Configure AWS: aws configure"
echo ""
info "Verify everything with:"
echo "  bash ~/dotfiles/scripts/total_installed_software_check.sh"
echo ""

if [ "$OS" = "macos" ]; then
  warn "macOS: Install Docker Desktop manually from https://www.docker.com/products/docker-desktop"
  warn "macOS: Install VS Code from https://code.visualstudio.com"
  warn "macOS: Install Cursor from https://cursor.sh"
fi
