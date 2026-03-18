# ========================
# tools/python.sh — Python and Virtual Environments
# ========================
# PURPOSE : Python aliases and venv workflow.
# YOUR SETUP: python3 at /usr/bin/python3
# ========================

command -v python3 > /dev/null 2>&1 || return 0

# --- Core ---
alias py='python3'
alias pip='pip3'
alias pyv='python3 --version'
alias pipv='pip3 --version'
alias pipls='pip3 list'
alias pipout='pip3 list --outdated'

# --- mkvenv: create venv and activate immediately ---
# Usage: mkvenv        → creates .venv/ in current dir
#        mkvenv myenv  → creates myenv/ in current dir
mkvenv() {
  local name="${1:-.venv}"
  python3 -m venv "$name" && . "$name/bin/activate"
  echo "Created and activated: $name"
  echo "Python: $(python --version)"
}

# --- venv_activate: smart venv activator ---
# Checks .venv, venv, env in that order
# Renamed to avoid conflict with the activate script inside venvs
# Usage: venv_activate
venv_activate() {
  if [ -f ".venv/bin/activate" ]; then
    . .venv/bin/activate
  elif [ -f "venv/bin/activate" ]; then
    . venv/bin/activate
  elif [ -f "env/bin/activate" ]; then
    . env/bin/activate
  else
    echo "No venv found. Run: mkvenv"
    return 1
  fi
  echo "Activated: $(which python)"
}

# alias so you can still type 'activate' to call it
alias activate='venv_activate'

# --- pip workflow ---
alias pipreqs='pip3 freeze > requirements.txt'
alias pipinstall='pip3 install -r requirements.txt'
alias pipup='pip3 install --upgrade pip'

# --- Python path debugging ---
alias pypath='python3 -c "import sys; [print(p) for p in sys.path]"'
alias pywhich='python3 -c "import sys; print(sys.executable)"'

# --- Quick HTTP server ---
# Usage: pyserve       → http://localhost:8000
#        pyserve 9000  → http://localhost:9000
pyserve() {
  local port="${1:-8000}"
  echo "Serving $(pwd) at http://localhost:$port"
  python3 -m http.server "$port"
}
