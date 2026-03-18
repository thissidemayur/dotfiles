# DNF packages you explicitly installed (not auto-dependencies)
dnf history userinstalled 2>/dev/null | head -80

# Cargo installed tools
ls ~/.cargo/bin/ 2>/dev/null

# Go installed binaries
ls ~/go/bin/ 2>/dev/null

# NPM global packages
npm list -g --depth=0 2>/dev/null

# Pip global packages
pip3 list 2>/dev/null

# Flatpak apps
flatpak list --app 2>/dev/null

# Snap packages (if any)
snap list 2>/dev/null

# Manual binaries in local bin
ls ~/.local/bin/ 2>/dev/null

# Check specific tools we discussed
echo "--- specific checks ---"
for tool in docker podman kubectl helm terraform ansible act aws node go rustc nvim code cursor bun python3 psql redis-cli mongosh foundry forge cast anvil tmux fzf eza bat fd rg delta lazygit btop dust xh jq tldr; do
  command -v $tool > /dev/null 2>&1 && echo "FOUND: $tool ($(which $tool))"
done