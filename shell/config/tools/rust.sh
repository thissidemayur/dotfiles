# ========================
# tools/rust.sh — Rust and Cargo
# ========================
# PURPOSE : Load Rust environment and cargo dev aliases.
# YOUR SETUP: rustc, cargo, clippy, rustfmt, rust-analyzer all installed
# NOTE: ~/.cargo/bin is already in PATH via functions.sh because
#   ALL cargo tools (eza, bat, dust, xh, btop) live there.
#   This file only adds the Rust DEVELOPMENT workflow on top.
# ========================

[ -f "$HOME/.cargo/env" ] || return 0

. "$HOME/.cargo/env"

# --- Build and run ---
# cb  : build debug (fast compile, slow binary — use during development)
# cbr : build release (slow compile, fast binary — use for production)
# cr  : compile and run immediately
# crr : compile and run optimized
alias cb='cargo build'
alias cbr='cargo build --release'
alias cr='cargo run'
alias crr='cargo run --release'

# --- Testing ---
# ct    : run all tests
# ctv   : verbose — shows each test name as it runs
# ctn   : run tests matching a name pattern
# cbench: run benchmarks
alias ct='cargo test'
alias ctv='cargo test -- --nocapture'
alias ctn='cargo test --test'
alias cbench='cargo bench'

# --- Code quality (run these before every commit) ---
# cc  : check syntax and types WITHOUT compiling — very fast
# ccl : clippy linter — catches bugs and bad patterns
# cf  : format code to Rust standard style
# cfix: auto-fix clippy warnings where possible
alias cc='cargo check'
alias ccl='cargo clippy'
alias cf='cargo fmt'
alias cfix='cargo clippy --fix'

# --- Project management ---
alias cu='cargo update'                # update dependencies
alias cdoc='cargo doc --open'          # generate and open docs
alias cnew='cargo new'                 # new binary project
alias cnewl='cargo new --lib'          # new library project
alias ctree='cargo tree'               # show dependency tree
alias cclean='cargo clean'             # remove build artifacts (frees disk space)

# --- Rustup: toolchain management ---
alias rustup-update='rustup update'
alias rustup-ls='rustup toolchain list'
alias rustup-stable='rustup default stable'
alias rustup-nightly='rustup default nightly'
alias rustup-components='rustup component list --installed'
