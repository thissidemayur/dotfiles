# ========================
# env.sh — Environment Variables
# Why: this loads first — everything else depends on these values.
# ========================

# --- Locale ---
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

# --- Core tools ---
export EDITOR="nvim"
export VISUAL="nvim"
export PAGER="less"
export BROWSER="firefox"

# --- Less pager behavior ---
# -R: show colors, -F: quit if content fits screen, -X: don't clear on exit
export LESS="-RFX"

# --- History (shared between bash and zsh) ---
export HISTSIZE=10000
export HISTFILESIZE=10000
export HISTCONTROL=ignoredups:erasedups

# --- XDG Base Directories (standard Linux config paths) ---
# Why: tools use these to find config. Setting them explicitly
# means your config always lands in predictable locations.
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CACHE_HOME="$HOME/.cache"

# --- Development ---
export BUN_INSTALL="$HOME/.bun"
export GOPATH="$HOME/go"