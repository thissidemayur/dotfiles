# ========================
# .commonshell.sh — Shell Configuration Bridge
# ========================
# PURPOSE : Single entry point sourced by both .zshrc and .bashrc.
#           This file does ONE job — load the layered config files
#           in the correct order. No aliases, no exports, no functions
#           live here directly. Everything delegates to its own file.
#
# LOAD ORDER (matters — each layer depends on the previous):
#   1. env.sh       → exports first, everything else references these
#   2. functions.sh → functions second, aliases may call functions
#   3. aliases.sh   → aliases third, can safely reference functions
#   4. paths.sh     → directory map, references $HOME from env.sh
#   5. tools/*      → last, heaviest, nothing depends on them loading first
#
# WHY THIS ORDER:
#   If aliases.sh loaded before functions.sh, any alias calling a
#   function would silently fail — the function doesn't exist yet.
#   If tools/ loaded before env.sh, $GOPATH and $NVM_DIR would be
#   empty when golang.sh and nvm.sh try to use them.
#
# ADDING NEW CONFIG:
#   Don't add anything directly to this file.
#   - New export?       → env.sh
#   - New alias?        → aliases.sh
#   - New function?     → functions.sh
#   - New directory?    → paths.sh
#   - New tool?         → tools/newtool.sh
#
# ARCHITECTURE: Architecture 2 inside Architecture 1
#   This file IS Architecture 1 (the bridge).
#   Everything under ~/.config/shell/ IS Architecture 2 (the layers).
# ========================

# --- Base config directory ---
# Single variable so if you ever move the config dir,
# you change one line here and everything still works.
SHELL_CONFIG="$HOME/.config/shell"

# --- Guard: verify config directory exists ---
# WHY: on a fresh machine before install.sh runs, this file might be
#   sourced before the config directory is set up. Return cleanly
#   instead of printing 20 "file not found" errors.
if [ ! -d "$SHELL_CONFIG" ]; then
  echo "⚠ Shell config not found at $SHELL_CONFIG"
  echo "  Run: cd ~/dotfiles && ./install.sh"
  return 0
fi

# ========================
# Layer 1 — Environment Variables
# ========================
# Must load first. Sets EDITOR, PAGER, GOPATH, NVM_DIR etc.
# Every subsequent layer may reference these variables.
[ -f "$SHELL_CONFIG/env.sh" ] && . "$SHELL_CONFIG/env.sh"

# ========================
# Layer 2 — Functions
# ========================
# Must load before aliases. Defines add_to_path() which aliases.sh
# and tools/ files call. Also adds universal PATH entries.
[ -f "$SHELL_CONFIG/functions.sh" ] && . "$SHELL_CONFIG/functions.sh"

# ========================
# Layer 3 — Aliases
# ========================
# Loads after functions so aliases can safely call any function.
[ -f "$SHELL_CONFIG/aliases.sh" ] && . "$SHELL_CONFIG/aliases.sh"

# ========================
# Layer 4 — Directory Map
# ========================
# Loads after env.sh so $HOME is confirmed set.
# Defines PROJECTS, CODEBOOK etc. and their cd aliases.
[ -f "$SHELL_CONFIG/paths.sh" ] && . "$SHELL_CONFIG/paths.sh"

# ========================
# Layer 5 — Tool Integrations
# ========================
# Loaded last — heaviest files, nothing else depends on them.
# Each file guards itself — if tool not installed, it returns silently.
# WHY LOOP: adding a new tool file is now just dropping a file in tools/
#   No need to add another line here — the loop picks it up automatically.
if [ -d "$SHELL_CONFIG/tools" ]; then
  for tool_file in "$SHELL_CONFIG/tools/"*.sh; do
    [ -f "$tool_file" ] && . "$tool_file"
  done
fi

# ========================
# Cleanup
# ========================
unset SHELL_CONFIG
