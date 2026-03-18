# ========================
# tools/llm.sh — Your Custom LLM CLI
# ========================
# PURPOSE : Integrate your self-developed LLM CLI into the shell workflow.
# ENTRYPOINT: llm (binary in /usr/local/bin — already in system PATH)
# WHY SEPARATE FILE: your LLM CLI is a core tool in your AI agent work.
#   Keeping its config isolated means you can update aliases and functions
#   here as your CLI gains new features — without touching anything else.
# ========================

# --- Guard: skip if llm binary not found ---
command -v llm > /dev/null 2>&1 || return 0

# --- Core aliases ---
alias ask='llm'                        # natural language shortcut
alias llmhelp='llm --help'

# --- Pipe helpers ---
# WHY FUNCTIONS NOT ALIASES: these need to accept arguments AND piped input
# which aliases cannot do cleanly

# llmfile: send a file's contents to your LLM with a prompt
# Usage: llmfile main.go "explain what this code does"
#        llmfile README.md "summarize this"
llmfile() {
  if [ -z "$1" ] || [ -z "$2" ]; then
    echo "Usage: llmfile <file> <prompt>"
    return 1
  fi
  [ -f "$1" ] || { echo "llmfile: '$1' is not a file"; return 1; }
  cat "$1" | llm "$2"
}

# llmcmd: run a command and pipe its output to your LLM
# Usage: llmcmd "git log --oneline -20" "summarize these commits"
#        llmcmd "cat error.log" "what is causing this error?"
llmcmd() {
  if [ -z "$1" ] || [ -z "$2" ]; then
    echo "Usage: llmcmd <command> <prompt>"
    return 1
  fi
  eval "$1" | llm "$2"
}

# llmdir: send all files in current directory to LLM with a prompt
# Usage: llmdir "what does this project do?"
# WARNING: only use on small directories — large codebases will overflow context
llmdir() {
  if [ -z "$1" ]; then
    echo "Usage: llmdir <prompt>"
    return 1
  fi
  find . -maxdepth 1 -type f | while read -r f; do
    echo "=== $f ==="
    cat "$f"
  done | llm "$1"
}

# llmdiff: explain current git diff using your LLM
# Usage: llmdiff
# Great for writing commit messages or understanding what changed
llmdiff() {
  git diff | llm "${1:-explain these code changes in plain English}"
}

# llmerror: pipe the last command's stderr into LLM for explanation
# Usage: run your failing command 2>error.tmp && llmerror
llmerror() {
  if [ -f error.tmp ]; then
    cat error.tmp | llm "explain this error and how to fix it"
  else
    echo "llmerror: run your command with '2>error.tmp' first"
    echo "Example: npm install 2>error.tmp && llmerror"
  fi
}
