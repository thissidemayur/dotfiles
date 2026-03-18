# ========================
# tools/tmux.sh — Tmux Session Management
# ========================
# PURPOSE : Tmux aliases and session helper functions.
# WHY SEPARATE FILE: Tmux session management is a workflow of its own.
#   These functions make the difference between tmux feeling like extra
#   work and tmux feeling invisible.
# WHAT TMUX GIVES YOU:
#   - Persistent sessions — terminal closes, work keeps running
#   - Split panes — code left, server right, logs bottom
#   - Named windows — one per project context
#   - Detach/reattach — leave a model running, come back later
#   Critical for: running local LLMs, long builds, SSH sessions
# ========================

# --- Guard: skip if tmux not installed ---
command -v tmux > /dev/null 2>&1 || return 0

# --- Core aliases ---
alias tls='tmux list-sessions'          # list all sessions
alias tks='tmux kill-session -t'       # kill a session by name
alias tkall='tmux kill-server'         # kill ALL sessions (nuclear)
alias tdetach='tmux detach'            # detach from current session

# --- ta: attach to session or create new one ---
# WHY THIS IS THE MOST IMPORTANT FUNCTION:
#   Without it: tmux new-session -s name OR tmux attach -t name
#   (you have to remember which one to use and type the full command)
#   With ta: one command always works — attaches if exists, creates if not
# Usage: ta              → attach to last session or create 'main'
#        ta myproject    → attach to myproject or create it
ta() {
  local name="${1:-main}"
  tmux attach-session -t "$name" 2>/dev/null \
    || tmux new-session -s "$name"
}

# --- tn: create new named session ---
# Usage: tn myproject
tn() {
  tmux new-session -s "${1:?Usage: tn <session-name>}"
}

# --- trename: rename current session ---
# Usage: trename newname
trename() {
  tmux rename-session "${1:?Usage: trename <new-name>}"
}

# --- tdev: open a standard dev layout ---
# WHY: setting up your standard 3-pane layout manually every time is
#      tedious. This opens your preferred layout in one command.
# Layout:
#   ┌─────────────────┬──────────────┐
#   │                 │   terminal   │
#   │    editor       ├──────────────┤
#   │   (nvim .)      │     logs     │
#   └─────────────────┴──────────────┘
# Usage: tdev                → opens in current dir as 'dev'
#        tdev myproject      → opens with session named myproject
tdev() {
  local name="${1:-dev}"
  local dir="${2:-$PWD}"

  # Create session with editor in main pane
  tmux new-session -d -s "$name" -c "$dir"

  # Split right for terminal (40% width)
  tmux split-window -h -p 40 -t "$name" -c "$dir"

  # Split bottom-right for logs
  tmux split-window -v -p 50 -t "$name" -c "$dir"

  # Go back to left pane and open editor
  tmux select-pane -t "$name:0.0"
  tmux send-keys -t "$name:0.0" "nvim ." Enter

  # Attach to the session
  tmux attach-session -t "$name"
}

# --- tllm: layout for running local LLM ---
# WHY: when running your LLM CLI you want one pane for the model,
#      one pane free for other work, both persistent if you close terminal
# Layout:
#   ┌───────────────────┐
#   │   your LLM CLI    │
#   ├───────────────────┤
#   │   work terminal   │
#   └───────────────────┘
# Usage: tllm
tllm() {
  local name="llm"
  tmux new-session -d -s "$name"
  tmux split-window -v -p 40 -t "$name"
  tmux select-pane -t "$name:0.0"
  tmux send-keys -t "$name:0.0" "llm" Enter
  tmux attach-session -t "$name"
}
