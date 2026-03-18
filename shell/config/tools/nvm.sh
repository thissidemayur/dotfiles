# ========================
# tools/nvm.sh — Node Version Manager
# ========================
# PURPOSE : Lazy-load NVM so node/npm are available without paying
#           the 300ms startup cost on every terminal open.
# HOW LAZY LOAD WORKS: stub functions named node, npm, npx etc. are
#   created at startup. First time you call any of them, the stub
#   sources the real NVM, removes itself, then calls the real command.
#   Every call after that goes directly to the real binary.
# YOUR VERSION: node v24.9.0 via NVM
# ========================

[ -s "$NVM_DIR/nvm.sh" ] || return 0

_nvm_lazy_load() {
  unset -f node npm npx nvm yarn pnpm bun 2>/dev/null
  [ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
  [ -s "$NVM_DIR/bash_completion" ] && . "$NVM_DIR/bash_completion"
}

node()  { _nvm_lazy_load; node  "$@"; }
npm()   { _nvm_lazy_load; npm   "$@"; }
npx()   { _nvm_lazy_load; npx   "$@"; }
nvm()   { _nvm_lazy_load; nvm   "$@"; }
pnpm()  { _nvm_lazy_load; pnpm  "$@"; }
bun()   { _nvm_lazy_load; bun   "$@"; }
