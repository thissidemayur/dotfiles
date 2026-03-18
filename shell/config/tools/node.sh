# ========================
# tools/node.sh — Node.js Global Tools
# ========================
# PURPOSE : Aliases for globally installed npm tools.
# YOUR GLOBALS: autocannon, clinic, dotenv-cli, pnpm, tsc, goreleaser, codex
# WHY SEPARATE FROM nvm.sh: nvm.sh handles the runtime loading.
#   This file handles the tools you installed globally into that runtime.
#   Separation means if you switch node versions, tooling aliases stay stable.
# ========================

command -v node > /dev/null 2>&1 || return 0

# --- TypeScript ---
# tsc  : compile TypeScript
# tsw  : watch mode — recompile on every file change
# tsinit: create tsconfig.json in current project
alias tsv='tsc --version'
alias tsw='tsc --watch'
alias tsinit='tsc --init'

# --- pnpm (fast npm alternative) ---
# WHY PNPM: uses a global content-addressed store — same package shared
#   across all projects, saves gigabytes of disk space vs npm
alias pn='pnpm'
alias pni='pnpm install'
alias pna='pnpm add'
alias pnad='pnpm add -D'               # add as dev dependency
alias pnrm='pnpm remove'
alias pnrd='pnpm run dev'
alias pnrb='pnpm run build'
alias pnrt='pnpm run test'
alias pnrs='pnpm run start'

# --- autocannon: HTTP load testing ---
# WHY: before deploying a backend, you should know how many req/s it handles
# Usage: acannon http://localhost:3000
#        acannon -c 100 -d 30 http://localhost:3000/api
#        (-c = connections, -d = duration in seconds)
alias acannon='autocannon'
alias acannon100='autocannon -c 100 -d 30'   # 100 connections, 30 seconds

# --- clinic: Node.js performance profiling ---
# WHY: when your Node server is slow, clinic identifies the bottleneck
# Usage: clinic doctor -- node server.js    → overall health check
#        clinic flame -- node server.js     → flamegraph of CPU usage
#        clinic bubbleprof -- node server.js → async bottlenecks
alias clinicdr='clinic doctor -- node'
alias clinicfl='clinic flame -- node'
alias clinicbp='clinic bubbleprof -- node'

# --- dotenv-cli: run commands with .env loaded ---
# WHY: running scripts that need env vars without dotenv-cli means
#   manually exporting everything. dotenv-cli loads .env automatically.
# Usage: dotenv node server.js
#        dotenv -- npm run migrate
alias dotenv='dotenv-cli'
alias devenv='dotenv-cli -- '          # prefix any command with devenv

# --- OpenAI Codex CLI ---
# Your AI coding assistant from npm globals
# Usage: codex "write a function that..."
#        codex --help
alias cx='codex'
