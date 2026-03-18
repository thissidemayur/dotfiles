# Tools Landscape

What every tool does, why it exists, and when to use it.

---

## Terminal and Shell

| Tool | Replaces | Why It's Better |
|---|---|---|
| `zsh` | bash | better autocomplete, plugins, scripting |
| `oh-my-zsh` | manual zsh config | plugin and theme management |
| `powerlevel10k` | default prompt | instant prompt, git info, context-aware |
| `zoxide` | `cd` | learns where you go, jump with `z name` |
| `fzf` | `Ctrl+R` | fuzzy search history, files, anything |
| `tmux` | multiple terminals | persistent sessions, split panes, detach |

---

## File Operations

| Tool | Replaces | Why It's Better |
|---|---|---|
| `eza` | `ls` | icons, git status, tree view, colors |
| `bat` | `cat` | syntax highlighting, line numbers, git markers |
| `fd` | `find` | simpler syntax, respects .gitignore, fast |
| `ripgrep (rg)` | `grep` | 10-100x faster, .gitignore aware |
| `dust` | `du` | visual tree showing disk usage |
| `delta` | diff pager | syntax-highlighted git diffs |

---

## Development

| Tool | Purpose |
|---|---|
| `neovim` | editor and IDE |
| `lazygit` | full TUI git client — visual branch management |
| `delta` | beautiful syntax-highlighted git diffs |
| `xh` | human-readable HTTP client for API testing |
| `jq` | parse and transform JSON from terminal |
| `yq` | same but for YAML (k8s configs, docker-compose) |
| `tldr` | practical command examples, faster than man |
| `btop` | TUI resource monitor — CPU, memory, processes |

---

## Languages

| Language | Version Manager | Key Tools |
|---|---|---|
| Node.js | NVM | npm, pnpm, bun, tsc, autocannon, clinic |
| Rust | rustup | cargo, clippy, rustfmt, rust-analyzer |
| Go | manual | gopls, staticcheck, air, goreleaser |
| Python | venv | pip, virtualenv |
| C/C++ | system gcc/g++ | cmake, valgrind, gdb |

---

## Backend Tools

| Tool | Purpose | When To Use |
|---|---|---|
| `psql` | PostgreSQL client | query databases, run migrations |
| `redis-cli` | Redis client | debug cache, check keys |
| `usql` | universal SQL client | connects to any database type |
| `grpcurl` | gRPC client | test gRPC services like curl |
| `websocat` | WebSocket client | test WebSocket connections |
| `autocannon` | HTTP load tester | benchmark your API before deploying |
| `clinic` | Node profiler | find CPU and async bottlenecks |
| `dive` | Docker image explorer | inspect image layers, reduce size |

---

## DevOps and Infra

| Tool | Purpose | Stage |
|---|---|---|
| `docker` | container runtime | development and production |
| `podman` | rootless containers | development (Fedora native) |
| `terraform` | infrastructure as code | provision cloud resources |
| `aws-cli` | AWS from terminal | deploy, manage, automate |
| `kubectl` | Kubernetes client | manage k8s clusters |
| `k9s` | Kubernetes TUI | visual cluster management |
| `helm` | Kubernetes packages | deploy applications to k8s |
| `act` | local CI/CD | test GitHub Actions without pushing |

---

## AI and LLM

| Tool | Purpose |
|---|---|
| Your LLM CLI | custom CLI at `/usr/local/bin/llm` |
| `@openai/codex` | OpenAI coding assistant (npm global) |
| `ollama` | run open source LLMs locally |
| `aider` | AI pair programmer in terminal |
| `sgpt` | pipe any text through GPT from shell |

---

## Security and Networking

| Tool | Purpose |
|---|---|
| `nmap` | port scanner and network discovery |
| `trippy` | TUI traceroute and network diagnostics |
| `bandwhich` | real-time bandwidth by process |
| `age` | simple modern file encryption |
| `sops` | secrets management for git repos |

---

## Install Priority

**Install immediately — you use these every day:**
zsh, oh-my-zsh, p10k, eza, bat, ripgrep, fzf, zoxide, delta, lazygit, btop, jq, tldr

**Install soon — you use these weekly:**
xh, dust, fd, tmux, neovim config, lazygit

**Install when starting DevOps work:**
kubectl, helm, k9s, terraform, act, aws-cli

**Install when doing AI work:**
ollama, your LLM CLI (already installed), aider

**Install when doing blockchain work:**
foundry (forge, cast, anvil)

---

## Checking What's Installed

```bash
bash ~/dotfiles/scripts/total_installed_software_check.sh
```

This scans DNF packages, cargo binaries, Go binaries, npm globals, pip packages, flatpak apps, and checks for specific tools by name.
