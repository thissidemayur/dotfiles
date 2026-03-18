# ========================
# aliases.sh — All Shell Aliases
# ========================
# PURPOSE : Short memorable names for commands you type constantly.
# RULE    : If it's just renaming or adding flags to one command — alias.
#           If it needs logic, conditions, or multiple steps — function in functions.sh.
# WHY     : Keeping all aliases in one file means you always know where to look.
#           Grouped by category so scanning is fast.
# POSIX   : alias syntax is identical in bash and zsh — safe in both.
# EDIT    : Add new aliases at the bottom of the relevant category section.
# ========================

# ========================
# Shell & Navigation
# ========================

# --- clear and reload ---
# cls: faster to type than 'clear', same muscle memory as Windows
# reload: restart shell completely — picks up all config changes
alias cls='clear'
alias reload='exec $SHELL'

# --- directory listing (eza replaces ls) ---
# WHY EZA: shows icons, git status per file, colors, human sizes — all at once
# ll  : detailed list — what you use 90% of the time
# la  : same but explicitly shows ALL including hidden dotfiles
# lt  : tree view — see folder structure without cd-ing around
# ls  : override default ls — even quick listings get colors and icons
alias ls='eza --icons --group-directories-first'
alias ll='eza -la --icons --group-directories-first --git'
alias la='eza -la --icons --group-directories-first --git --all'
alias lt='eza --tree --icons --level=2'
alias lta='eza --tree --icons --level=3 --all'

# --- safer file operations ---
# WHY -i FLAG: prompts before overwrite/delete — saves you from disasters
# WHY -v FLAG: shows what's happening — you see exactly what moved/deleted
# These feel slower at first. After one accidental rm you'll be grateful.
alias cp='cp -iv'
alias mv='mv -iv'
alias rm='rm -iv'

# ========================
# File Viewing
# ========================

# --- bat replaces cat ---
# WHY BAT: syntax highlighting, line numbers, git diff markers built in
# --paging=never: don't open less for small files, just print
alias cat='bat --paging=never'

# --- ripgrep replaces grep ---
# WHY RG: 10-100x faster than grep, respects .gitignore automatically,
#         shows context, colors matches — strictly better for code search
alias grep='rg'

# ========================
# Fuzzy Finding
# ========================

# --- fzf shortcuts ---
# fz: launch fzf standalone fuzzy finder
# fh: fuzzy search your shell history and execute selected command
alias fz='fzf'
alias fh='$(history | fzf | sed "s/^[ ]*[0-9]*[ ]*//")'

# ========================
# System & Monitoring
# ========================

# --- process and resource monitoring ---

command -v btop  > /dev/null 2>&1 && alias top='btop'
command -v btop  > /dev/null 2>&1 && alias htop='btop'
command -v dust  > /dev/null 2>&1 && alias du='dust'
command -v eza   > /dev/null 2>&1 && alias ls='eza --icons --group-directories-first'
command -v eza   > /dev/null 2>&1 && alias ll='eza -la --icons --group-directories-first --git'
command -v bat   > /dev/null 2>&1 && alias cat='bat --paging=never'
command -v rg    > /dev/null 2>&1 && alias grep='rg'
command -v xh    > /dev/null 2>&1 && alias http='xh'

# --- disk usage ---
# dust replaces du — visual tree showing what's eating your disk
alias du='dust'

# --- open ports ---
# WHY: knowing what's listening is fundamental for dev and DevOps debugging
alias ports='sudo lsof -i -P -n | grep LISTEN'

# --- please: rerun last command with sudo ---
# WHY: you type a command, get permission denied, then have to retype it with sudo
# 'please' reruns the exact last command with sudo — no retyping
# Example: cat /etc/shadow → permission denied → please → runs with sudo
alias please='sudo $(fc -ln -1)'

# ========================
# System Maintenance (Fedora/DNF)
# ========================

# --- package management ---
# update: full system upgrade — refresh metadata + upgrade all packages
# clean:  remove orphaned packages and cached package files
# WHY COMBINED: these two are almost always run together after an update
alias update='sudo dnf upgrade --refresh -y'
alias clean='sudo dnf autoremove -y && sudo dnf clean all'
alias install='sudo dnf install -y'
alias remove='sudo dnf remove -y'
alias search='dnf search'

# ========================
# Git
# ========================
# WHY SHORT ALIASES: git commands are typed hundreds of times per day.
# Every keystroke saved across a day adds up to minutes saved per week.

alias gs='git status -sb'              # -sb: short format + branch info
alias ga='git add .'                   # stage everything in current dir
alias gaa='git add --all'              # stage everything including deletions
alias gc='git commit -m'              # Usage: gc "your message"
alias gca='git commit --amend'        # amend last commit (message or content)
alias gp='git push'                   # push to origin
alias gpf='git push --force-with-lease' # safer force push — fails if remote changed
alias gl='git log --oneline --graph --decorate --all'  # visual branch graph
alias glo='git log --oneline -20'     # last 20 commits, clean
alias gb='git branch'                 # list local branches
alias gba='git branch --all'          # list all branches including remote
alias gco='git checkout'              # switch branch
alias gcob='git checkout -b'          # create and switch to new branch
alias gd='git diff'                   # diff unstaged changes
alias gds='git diff --staged'         # diff staged changes (what will be committed)
alias gst='git stash'                 # stash current changes
alias gstp='git stash pop'            # restore last stash
alias gfetch='git fetch --all --prune' # fetch all remotes, remove deleted branches
alias gmerge='git merge --no-ff'      # merge with a merge commit always (no fast-forward)
alias grebase='git rebase -i HEAD~5'  # interactive rebase last 5 commits

# ========================
# Editors
# ========================

# --- code editors ---
# --reuse-window: opens file in existing VS Code window instead of spawning new one
# WHY: without this flag, every 'code file.txt' opens a brand new window — clutter
alias code='code --reuse-window'
alias cursor='cursor --reuse-window'
alias vim='nvim'
alias vi='nvim'

# ========================
# Modern Tool Shortcuts
# ========================

# --- http client (xh replaces curl for API testing) ---
# WHY XH: human-readable output, automatic JSON formatting, simpler syntax
# Usage: xh GET https://api.example.com/users
#        xh POST https://api.example.com/users name=mayur
alias http='xh'
alias https='xh --https'

# --- tldr: practical command examples ---
# WHY: man pages are comprehensive but slow to read.
#      tldr shows the 5 most common usages immediately.
# Usage: tldr tar   → shows most common tar usage examples
alias help='tldr'

# --- btop shortcut (already aliased top/htop above) ---
alias monitor='btop'

# ========================
# Python
# ========================

alias py='python3'                     # python3 is the default everywhere now
alias pip='pip3'                       # same — pip3 explicitly
alias pythonv='python3 --version'
alias venv='python3 -m venv .venv'    # create venv in current dir
alias activate='source .venv/bin/activate'  # activate local venv
alias deactivate='deactivate'         # explicit for muscle memory

# ========================
# Node / Bun
# ========================

alias nodev='node --version'
alias npmv='npm --version'
alias bunv='bun --version'
alias nrd='npm run dev'               # start dev server (most common npm script)
alias nrb='npm run build'             # build for production
alias nrs='npm run start'             # start production server
alias nrt='npm run test'              # run tests
alias brd='bun run dev'               # same but with bun
alias brb='bun run build'
alias brs='bun run start'
alias brt='bun run test'
alias ni='npm install'
alias nid='npm install --save-dev'
alias bi='bun install'

# ========================
# Go
# ========================

alias gov='go version'
alias gor='go run .'                  # run main package in current dir
alias gob='go build ./...'            # build all packages
alias got='go test ./...'             # test all packages
alias gomod='go mod tidy'             # clean up go.mod and go.sum
alias goget='go get'                  # install a go package

# ========================
# C / C++
# ========================

alias ccv='gcc --version'
alias cppv='g++ --version'
alias cc='gcc'
alias cpp='g++'
alias mkdebug='cmake -DCMAKE_BUILD_TYPE=Debug ..'     # cmake debug build
alias mkrelease='cmake -DCMAKE_BUILD_TYPE=Release ..' # cmake release build

# ========================
# Podman
# ========================
# WHY PODMAN: daemonless, rootless, Docker-compatible — Fedora default
# All podman commands are identical to docker — just prefixed with podman

alias pps='podman ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'
alias ppa='podman ps -a --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'
alias pstop='podman stop $(podman ps -q)'     # stop ALL running containers
alias prm='podman rm $(podman ps -a -q)'      # remove ALL stopped containers
alias prmi='podman rmi'                        # remove image
alias plogs='podman logs -f'                   # follow container logs
alias pexec='podman exec -it'                  # exec into running container
# Usage: pexec container-name bash

# ========================
# Docker
# ========================
# Using real Docker (required for DMR)

alias dps='docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'
alias dpsa='docker ps -a --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'
alias dstop='docker stop $(docker ps -q)'      # stop ALL running containers
alias drm='docker rm $(docker ps -a -q)'       # remove ALL stopped containers
alias drmi='docker rmi'                        # remove image
alias dlogs='docker logs -f'                   # follow container logs
alias dexec='docker exec -it'                  # exec into container
alias dprune='docker system prune -f'          # clean unused images/containers
alias dcompose='docker compose'                # shortcut
alias dcup='docker compose up -d'             # start compose stack detached
alias dcdown='docker compose down'            # stop compose stack
alias dclogs='docker compose logs -f'         # follow compose logs
# Usage: dexec container-name bash
#        dclogs service-name



# ========================
# Networking & Security
# ========================

alias myip='curl -s https://ipinfo.io/ip'     # your public IP
alias localip='ip route get 1 | awk "{print \$7; exit}"'  # local IP
alias ping='ping -c 5'                         # ping 5 times then stop
alias headers='xh --headers'                  # show HTTP response headers only

# ========================
# Miscellaneous Utilities
# ========================

# --- quick directory size ---
alias dirsize='du -sh'                # how big is this directory?

# --- show hidden files reminder ---
alias dotfiles='ls -la | grep "^\."'  # list only dotfiles in current dir

# --- timestamp ---
alias now='date +"%Y-%m-%d %H:%M:%S"' # current datetime, useful for logs/filenames

# --- weather (fun but useful) ---
# Usage: weather        → your location
#        weather London → specific city
alias weather='curl -s wttr.in'

# --- reload shell config without restarting ---
alias src='source ~/.zshrc'
