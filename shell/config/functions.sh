# ========================
# functions.sh — Reusable Shell Functions
# ========================
# PURPOSE : Reusable logic that can be called by name like a command.
# RULE    : If it has logic (conditions, loops, multiple steps) — it's a function.
#           If it's just a shortcut for one command — it's an alias in aliases.sh.
# WHY     : This file loads before aliases.sh so aliases can safely call any
#           function defined here without ordering problems.
# POSIX   : All functions use [ ] single brackets, not [[ ]] double brackets.
#           This file is sourced by both bash and zsh through the bridge.
#           Double brackets are shell-specific and would break in bash.
# EDIT    : Add new utility functions here. One function, one job.
# ========================

# ========================
# PATH Management
# ========================

# --- add_to_path: safely add a directory to PATH ---
# WHY THIS EXISTS:
#   Blindly doing PATH="$dir:$PATH" every shell start causes PATH to grow
#   endlessly — you end up with the same directory 10+ times in nested shells.
#   This function guards against both duplicates and non-existent directories.
#
# HOW IT WORKS:
#   1. Check the directory actually exists on disk — skip phantom paths
#   2. Use case pattern matching to check if already in PATH — skip duplicates
#   3. Only then prepend to PATH
#
# Usage: add_to_path "/some/bin/dir"
# Example:
#   add_to_path "$HOME/.local/bin"   → adds if exists and not already present
#   add_to_path "/fake/path"         → silently skipped, dir doesn't exist
add_to_path() {
  [ -d "$1" ] || return 0
  case ":$PATH:" in
    *":$1:"*) return 0 ;;
    *) export PATH="$1:$PATH" ;;
  esac
}

# --- Universal PATH additions ---
# WHY HERE and not in tools/ files:
#   These paths are needed by everything, not one specific tool.
#   $HOME/.local/bin is where pip --user, manual binaries, and go install land.
#   $HOME/.cargo/bin is where ALL rust-compiled tools land (eza, bat, fd, rg, delta).
#   They must be in PATH before any tool file tries to use those binaries.
add_to_path "$HOME/.local/bin"
add_to_path "$HOME/.cargo/bin"
add_to_path "$HOME/.bun/bin"

# ========================
# Directory & Navigation
# ========================

# --- mkcd: make a directory and cd into it immediately ---
# WHY: mkdir then cd is something you do dozens of times a day.
#      One command, no context switch, cursor lands inside the new folder.
#
# Usage: mkcd <dirname>
# Example:
#   mkcd my-new-api         → creates folder, you're now inside it
#   mkcd a/b/c              → creates full path, lands in c/
mkcd() {
  mkdir -p "$1" && cd "$1" || return 1
}

# --- up: go up N directory levels ---
# WHY: counting dots in 'cd ../../..' is error-prone and slow to type.
#      'up 3' is instant and readable.
#
# Usage: up [N]
# Example:
#   # current dir: ~/Documents/mayur/projects/monolithic/mern/src/components
#   up 1    → ~/Documents/mayur/projects/monolithic/mern/src
#   up 3    → ~/Documents/mayur/projects/monolithic
#   up 6    → ~
#   up      → goes up 1 level (default when no argument given)
up() {
  local count="${1:-1}"
  local path=""
  local i=0
  while [ "$i" -lt "$count" ]; do
    path="../$path"
    i=$((i + 1))
  done
  cd "$path" || return 1
}

# --- extract: universal archive extractor ---
# WHY: every archive format needs different flags — nobody memorizes them all.
#      tar -xzf vs tar -xjf vs unzip vs gunzip — one command handles all.
#
# Usage: extract <file>
# Example:
#   extract project.tar.gz     → extracts to current directory
#   extract data.zip           → extracts to current directory
#   extract backup.tar.bz2     → extracts to current directory
extract() {
  if [ -f "$1" ]; then
    case "$1" in
      *.tar.gz)  tar -xzf "$1"  ;;
      *.tar.bz2) tar -xjf "$1"  ;;
      *.tar.xz)  tar -xJf "$1"  ;;
      *.tar)     tar -xf  "$1"  ;;
      *.zip)     unzip    "$1"  ;;
      *.gz)      gunzip   "$1"  ;;
      *.bz2)     bunzip2  "$1"  ;;
      *.xz)      unxz     "$1"  ;;
      *.rar)     unrar x  "$1"  ;;
      *)         echo "extract: unknown format '$1'" ; return 1 ;;
    esac
  else
    echo "extract: '$1' is not a file"
    return 1
  fi
}

# ========================
# Development Utilities
# ========================

# --- port: show what process is using a port ---
# WHY: when your dev server won't start, the first question is always
#      "what's already on that port?" — this answers it instantly.
#
# Usage: port <number>
# Example:
#   port 3000    → shows what's running on port 3000 (your node server?)
#   port 8080    → shows what's on 8080 (another dev server?)
#   port 5432    → is postgres running?
#   port 6379    → is redis running?
port() {
  sudo lsof -i :"$1" -P -n | grep LISTEN
}

# --- path: print PATH entries one per line, numbered ---
# WHY: $PATH is a colon-separated wall of text — completely unreadable.
#      This makes it scannable, numbered, and easy to debug.
#      Use this whenever you're asking "why can't the shell find X?"
#
# Usage: path
# Example output:
#   1  /home/thissidemayur/.local/bin
#   2  /home/thissidemayur/.cargo/bin
#   3  /usr/local/go/bin
#   4  /usr/bin
path() {
  echo "$PATH" | tr ':' '\n' | nl
}

# --- confirm: prompt before running a dangerous command ---
# WHY: some operations are irreversible. A confirmation step forces
#      you to think before executing. Use this inside your own scripts
#      anywhere the consequence of a mistake is painful.
#
# Usage: confirm "<message>" && <command>
# Example:
#   confirm "Delete build folder?" && rm -rf ./build
#   confirm "Deploy to production?" && ./deploy.sh
#   confirm "Wipe database?" && psql -c "DROP DATABASE myapp"
#
# Accepts: y, Y, yes, YES — anything else cancels
confirm() {
  printf "%s [y/N] " "${1:-Are you sure?}"
  read -r reply
  case "$reply" in
    [yY][eE][sS]|[yY]) return 0 ;;
    *) echo "Cancelled." ; return 1 ;;
  esac
}

# ========================
# Git Utilities
# ========================

# --- gclone: clone a repo and cd into it immediately ---
# WHY: git clone then cd is the most repeated two-step in all of dev work.
#      This collapses it to one command. You land inside the repo instantly.
#
# Usage: gclone <url>
# Example:
#   gclone https://github.com/user/repo   → clones and cds into repo/
#   gclone git@github.com:user/repo.git   → works with SSH too
gclone() {
  git clone "$1" && cd "$(basename "$1" .git)" || return 1
}

# --- gclean: remove local branches already merged into main ---
# WHY: after weeks of work your local branch list fills with stale branches.
#      This safely removes only merged branches — nothing unmerged is touched.
#      Never removes main, master, dev, or develop even if merged.
#
# Usage: git_clean_branches
# Example:
#   # before: main, feature/auth (merged), fix/typo (merged), feature/wip (not merged)
#   git_clean_branches
#   # after:  main, feature/wip
git_clean_branches() {
  git branch --merged main \
    | grep -v '^\*\|main\|master\|dev\|develop' \
    | xargs -n 1 git branch -d
}

# ========================
# System Utilities
# ========================

# --- sysinfo: print a full system overview ---
# WHY: useful the moment you SSH into any machine — gives you full context
#      in one command. Also useful on your own machine after a fresh install.
#
# Usage: sysinfo
# Example output:
#   Host    : fedora
#   OS      : Fedora Linux 43 (Workstation Edition)
#   Kernel  : 6.11.x-300.fc43.x86_64
#   Uptime  : up 3 hours, 22 minutes
#   Shell   : /bin/zsh
#   CPU     : AMD Ryzen 7 5800H with Radeon Graphics
#   GPU     : NVIDIA GeForce RTX 3060 / AMD Radeon (if present)
#   Memory  : 6.2Gi used / 16Gi total
#   Disk    : 45G used / 500G total (9% full)
sysinfo() {
  echo "Host    : $(hostname)"
  echo "OS      : $(grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"')"
  echo "Kernel  : $(uname -r)"
  echo "Uptime  : $(uptime -p)"
  echo "Shell   : $SHELL"
  echo "CPU     : $(grep 'model name' /proc/cpuinfo | head -1 | cut -d: -f2 | xargs)"
  echo "Cores   : $(nproc) logical / $(grep 'cpu cores' /proc/cpuinfo | head -1 | cut -d: -f2 | xargs) physical"

  # GPU detection — tries nvidia-smi first, falls back to lspci
  if command -v nvidia-smi > /dev/null 2>&1; then
    echo "GPU     : $(nvidia-smi --query-gpu=name --format=csv,noheader | head -1)"
  else
    gpu=$(lspci 2>/dev/null | grep -i 'vga\|3d\|display' | head -1 | cut -d: -f3 | xargs)
    echo "GPU     : ${gpu:-not detected}"
  fi

  echo "Memory  : $(free -h | awk '/^Mem/ {print $3 " used / " $2 " total"}')"
  echo "Disk    : $(df -h / | awk 'NR==2 {print $3 " used / " $2 " total (" $5 " full)"}')"
  echo "Network : $(ip route get 1 2>/dev/null | awk '{print $7; exit}' || echo 'offline')"
}
