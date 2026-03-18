#!/bin/bash
# ========================
# install.sh — Dotfiles Installation Script
# ========================
# PURPOSE : Set up symlinks so the system reads config from this repo.
#           Run this once on any new machine after cloning the repo.
#
# WHAT IT DOES:
#   1. Creates ~/.config/shell/ → ~/dotfiles/shell/config/
#   2. Symlinks ~/.zshrc        → ~/dotfiles/shell/zshrc
#   3. Symlinks ~/.bashrc       → ~/dotfiles/shell/bashrc
#   4. Symlinks ~/.commonshell.sh → ~/dotfiles/shell/commonshell.sh
#   5. Symlinks ~/.gitconfig    → ~/dotfiles/git/gitconfig
#   6. Symlinks ~/.tmux.conf    → ~/dotfiles/tmux/tmux.conf
#
# USAGE:
#   git clone https://github.com/thissidemayur/dotfiles ~/dotfiles
#   cd ~/dotfiles
#   chmod +x install.sh
#   ./install.sh
#
# SAFE TO RUN MULTIPLE TIMES:
#   Existing symlinks are removed and recreated.
#   Real files are backed up before being replaced.
# ========================

set -e  # exit immediately if any command fails

# --- Colors for output ---
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # no color

DOTFILES="$HOME/dotfiles"
BACKUP_DIR="$HOME/.dotfiles_backup/$(date +%Y%m%d_%H%M%S)"

# --- Helper functions ---
info()    { printf "${BLUE}[info]${NC}  %s\n" "$1"; }
success() { printf "${GREEN}[ok]${NC}    %s\n" "$1"; }
warn()    { printf "${YELLOW}[warn]${NC}  %s\n" "$1"; }
error()   { printf "${RED}[error]${NC} %s\n" "$1"; }

# --- backup_file: back up a real file before replacing with symlink ---
# WHY: if you have a hand-edited ~/.zshrc that isn't in the repo yet,
#   this saves it before the symlink overwrites it.
backup_file() {
  local file="$1"
  if [ -f "$file" ] && [ ! -L "$file" ]; then
    mkdir -p "$BACKUP_DIR"
    cp "$file" "$BACKUP_DIR/"
    warn "Backed up $file → $BACKUP_DIR/$(basename "$file")"
  fi
}

# --- make_link: create a symlink safely ---
# Removes existing symlink or backs up real file, then creates new symlink
make_link() {
  local src="$1"   # real file in dotfiles repo
  local dst="$2"   # where symlink should appear

  # Verify source exists
  if [ ! -e "$src" ]; then
    error "Source not found: $src"
    return 1
  fi

  # Back up real file if it exists
  backup_file "$dst"

  # Remove existing symlink
  [ -L "$dst" ] && rm "$dst"

  # Remove existing real file (after backup)
  [ -f "$dst" ] && rm "$dst"

  # Create parent directory if needed
  mkdir -p "$(dirname "$dst")"

  # Create the symlink
  ln -s "$src" "$dst"
  success "Linked $dst → $src"
}

# ========================
# Start Installation
# ========================

echo ""
info "Starting dotfiles installation..."
info "Dotfiles repo: $DOTFILES"
info "Backup dir:    $BACKUP_DIR"
echo ""

# --- Verify we're running from the right place ---
if [ ! -d "$DOTFILES" ]; then
  error "Dotfiles directory not found at $DOTFILES"
  error "Clone the repo first: git clone https://github.com/thissidemayur/dotfiles ~/dotfiles"
  exit 1
fi

# ========================
# Shell Config Files
# ========================

info "Setting up shell config..."

# ~/.commonshell.sh → ~/dotfiles/shell/commonshell.sh
# WHY: both .zshrc and .bashrc source this file by name
make_link "$DOTFILES/shell/commonshell.sh" "$HOME/.commonshell.sh"

# ~/.zshrc → ~/dotfiles/shell/zshrc
make_link "$DOTFILES/shell/zshrc" "$HOME/.zshrc"

# ~/.bashrc → ~/dotfiles/shell/bashrc
make_link "$DOTFILES/shell/bashrc" "$HOME/.bashrc"

# ========================
# Config Directory
# ========================

info "Setting up config directory..."

# ~/.config/shell → ~/dotfiles/shell/config
# WHY DIRECTORY SYMLINK: instead of symlinking each file individually,
#   we symlink the whole directory. Adding a new file to tools/ in the
#   repo automatically becomes available — no install.sh update needed.
if [ -d "$HOME/.config/shell" ] && [ ! -L "$HOME/.config/shell" ]; then
  warn "$HOME/.config/shell exists as real directory — backing up"
  mkdir -p "$BACKUP_DIR"
  mv "$HOME/.config/shell" "$BACKUP_DIR/shell"
fi

[ -L "$HOME/.config/shell" ] && rm "$HOME/.config/shell"
ln -s "$DOTFILES/shell/config" "$HOME/.config/shell"
success "Linked ~/.config/shell → $DOTFILES/shell/config"

# ========================
# Git Config
# ========================

info "Setting up git config..."

if [ -f "$DOTFILES/git/gitconfig" ]; then
  make_link "$DOTFILES/git/gitconfig" "$HOME/.gitconfig"
else
  warn "git/gitconfig not found — skipping (we will create it next)"
fi

# ========================
# Tmux Config
# ========================

info "Setting up tmux config..."

if [ -f "$DOTFILES/tmux/tmux.conf" ]; then
  make_link "$DOTFILES/tmux/tmux.conf" "$HOME/.tmux.conf"
else
  warn "tmux/tmux.conf not found — skipping (create it later)"
fi

# ========================
# Done
# ========================

echo ""
success "Installation complete!"
echo ""
info "Next steps:"
echo "  1. source ~/.zshrc"
echo "  2. Verify with: echo \$EDITOR && ll && sysinfo"
echo ""

if [ -d "$BACKUP_DIR" ]; then
  info "Your original files were backed up to: $BACKUP_DIR"
fi
