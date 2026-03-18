#!/bin/bash
# ========================
# total_installed_software_check.sh
# ========================
# PURPOSE : Scan all installed software across every package manager.
# USAGE   : bash ~/dotfiles/scripts/total_installed_software_check.sh
# ========================

echo "=== DNF User-Installed Packages ==="
dnf history userinstalled 2>/dev/null | head -80

echo ""
echo "=== Cargo Binaries ==="
ls ~/.cargo/bin/ 2>/dev/null

echo ""
echo "=== Go Binaries ==="
ls ~/go/bin/ 2>/dev/null

echo ""
echo "=== NPM Global Packages ==="
npm list -g --depth=0 2>/dev/null

echo ""
echo "=== Pip Global Packages ==="
pip3 list 2>/dev/null

echo ""
echo "=== Flatpak Apps ==="
flatpak list --app 2>/dev/null

echo ""
echo "=== Snap Packages ==="
snap list 2>/dev/null

echo ""
echo "=== Manual Binaries (~/.local/bin) ==="
ls ~/.local/bin/ 2>/dev/null

echo ""
echo "=== Specific Tool Checks ==="
for tool in docker podman kubectl helm terraform ansible act aws \
  node go rustc nvim code cursor bun python3 psql redis-cli \
  mongosh forge cast anvil tmux fzf eza bat fd rg delta \
  lazygit btop dust xh jq tldr zoxide llm; do
  command -v $tool > /dev/null 2>&1 \
    && echo "FOUND : $tool ($(which $tool))" \
    || echo "MISSING: $tool"
done
EOF

chmod +x ~/dotfiles/scripts/total_installed_software_check.sh

# Commit everything
cd ~/dotfiles
git add .
git commit -m "docs: add README, INSTALL, ALIASES, TOOLS — complete documentation"
git push origin main
git log --oneline