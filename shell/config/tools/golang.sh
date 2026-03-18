# ========================
# tools/golang.sh — Go Programming Language
# ========================
# PURPOSE : Go PATH additions and dev workflow aliases.
# YOUR SETUP: go installed at /usr/local/go, gopls + staticcheck in ~/go/bin
# TWO PATH ADDITIONS EXPLAINED:
#   GOROOT/bin → the go compiler itself (go, gofmt, vet)
#   GOPATH/bin → tools YOU installed with go install
#                (gopls, staticcheck, air, goreleaser etc.)
# ========================

[ -d "$GOROOT/bin" ] || [ -d "/usr/local/go/bin" ] || return 0

add_to_path "/usr/local/go/bin"
add_to_path "$GOPATH/bin"

# --- Build and run ---
# gor  : run main package in current dir
# gorw : run with air (live reload) — install: go install github.com/air-verse/air@latest
# gob  : build current package
# goba : build ALL packages in module
alias gor='go run .'
alias gorw='air'
alias gob='go build'
alias goba='go build ./...'

# --- Testing ---
# got    : test all packages
# gotv   : verbose — shows each test name
# gotr   : run tests matching pattern
# gobench: run benchmarks
# gocover: generate coverage report and open in browser
alias got='go test ./...'
alias gotv='go test -v ./...'
alias gotr='go test -run'
alias gobench='go test -bench=. ./...'
alias gocover='go test -coverprofile=coverage.out ./... && go tool cover -html=coverage.out'

# --- Code quality ---
# govet  : check for common mistakes (always run before commit)
# gofmt  : format all .go files in place
# golint : staticcheck linter (you have this installed)
alias govet='go vet ./...'
alias gofmt='gofmt -w .'
alias golint='staticcheck ./...'

# --- Module management ---
alias gomod='go mod tidy'              # clean up go.mod and go.sum
alias goget='go get'                   # install/update a dependency
alias goinit='go mod init'             # initialize new module
alias gomodgraph='go mod graph'        # visualize dependency graph

# --- Environment info ---
alias goenv='go env'
alias goversion='go version'
alias gopath='echo $GOPATH'

# --- goreleaser: Go release automation (you have this installed) ---
# WHY: automates building binaries for multiple platforms and creating
#   GitHub releases — critical when you want to distribute your LLM CLI
# Usage: goreleaser release --snapshot --clean  (test release without publishing)
#        goreleaser release                      (real release — needs git tag)
alias grls='goreleaser release --snapshot --clean'  # test release
alias grlscheck='goreleaser check'                  # validate .goreleaser.yml config

# --- gopls: Go language server (you have this installed) ---
# gopls runs automatically via your editor — no aliases needed
# but useful to know it's there for debugging editor issues
alias goplsv='gopls version'
