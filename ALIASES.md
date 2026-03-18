# Aliases Quick Reference

Complete cheatsheet for every alias and function in this dotfiles setup.

---

## Navigation

| Command | Does |
|---|---|
| `z <dir>` | Smart jump to directory (learns from usage) |
| `up <n>` | Go up N directory levels |
| `mkcd <name>` | Create directory and cd into it |
| `dots` | cd into dotfiles repo |
| `projects` | cd into projects directory |
| `codebook` | cd into learning notes |
| `lpu` | cd into university directory |
| `5thsem` / `6thsem` | cd into semester directories |

---

## File Operations

| Command | Does |
|---|---|
| `ll` | Detailed list with icons and git status |
| `la` | Same but shows all hidden files |
| `lt` | Tree view 2 levels deep |
| `cat <file>` | View with syntax highlighting (bat) |
| `grep <term>` | Fast search with ripgrep |
| `extract <file>` | Extract any archive format |
| `dirsize` | Visual disk usage tree |

---

## Git

| Command | Does |
|---|---|
| `gs` | Short status with branch |
| `ga` | Stage all changes |
| `gc "message"` | Commit with message |
| `gp` | Push to origin |
| `gl` | Visual branch graph |
| `gco <branch>` | Checkout branch |
| `gcob <branch>` | Create and checkout new branch |
| `gd` | Diff unstaged |
| `gds` | Diff staged |
| `gst` | Stash changes |
| `gstp` | Pop stash |
| `gclone <url>` | Clone and cd into repo |
| `gclean` | Remove merged branches |
| `gpf` | Force push safely |

---

## Docker

| Command | Does |
|---|---|
| `dps` | Running containers |
| `dpsa` | All containers |
| `dcup` | Start compose stack |
| `dcdown` | Stop compose stack |
| `dclogs` | Follow compose logs |
| `dsh <name>` | Shell into container |
| `dip <name>` | Get container IP |
| `denv <name>` | Show container env vars |
| `dclean` | Remove all unused resources |

---

## Development

| Command | Does |
|---|---|
| `port <n>` | What's using this port? |
| `path` | Show PATH entries numbered |
| `sysinfo` | Full system overview |
| `confirm "msg" && cmd` | Confirm before running |
| `please` | Rerun last command with sudo |
| `ports` | Show all listening ports |

---

## Python

| Command | Does |
|---|---|
| `py` | python3 |
| `pip` | pip3 |
| `mkvenv` | Create .venv and activate |
| `activate` | Smart venv activator |
| `pyserve` | HTTP server in current dir |
| `pipreqs` | Freeze requirements.txt |

---

## Go

| Command | Does |
|---|---|
| `gor` | go run . |
| `got` | go test ./... |
| `gob` | go build |
| `gomod` | go mod tidy |
| `govet` | go vet ./... |
| `gocover` | Coverage report in browser |

---

## Rust

| Command | Does |
|---|---|
| `cr` | cargo run |
| `cb` | cargo build |
| `ct` | cargo test |
| `cc` | cargo check (fast) |
| `ccl` | cargo clippy |
| `cf` | cargo fmt |

---

## Terraform

| Command | Does |
|---|---|
| `tfi` | terraform init |
| `tfp` | terraform plan |
| `tfa` | terraform apply |
| `tfd` | terraform destroy |
| `tfworkspace` | Interactive workspace switcher |
| `tfprotect` | Safe destroy with confirmation |

---

## Tmux

| Command | Does |
|---|---|
| `ta <name>` | Attach or create session |
| `tdev` | Open dev layout (editor + terminal + logs) |
| `tllm` | Open LLM layout |
| `tls` | List sessions |
| `tks <name>` | Kill session |

---

## System

| Command | Does |
|---|---|
| `update` | Full system upgrade |
| `clean` | Remove orphaned packages |
| `install` | dnf install -y |
| `myip` | Your public IP |
| `weather` | Weather in terminal |
| `now` | Current timestamp |
| `reload` | Restart shell |
| `src` | Source .zshrc |
