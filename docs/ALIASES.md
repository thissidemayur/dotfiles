# Aliases and Functions Reference

Every alias and function in this dotfiles setup, grouped by category.
For full details see the source files in `shell/config/`.

---

## Quick Edit Shortcuts

| Alias | Opens |
|---|---|
| `ezsh` | `.zshrc` in nvim |
| `ebash` | `.bashrc` in nvim |
| `ecommon` | `.commonshell.sh` in nvim |
| `eenv` | `env.sh` in nvim |
| `ealiases` | `aliases.sh` in nvim |
| `efunctions` | `functions.sh` in nvim |
| `epaths` | `paths.sh` in nvim |
| `egit` | `gitconfig` in nvim |
| `dots` | cd into dotfiles repo |

---

## Shell and Navigation

| Alias / Function | Does |
|---|---|
| `cls` | clear screen |
| `reload` | restart shell completely |
| `src` | source ~/.zshrc |
| `up <n>` | go up N directory levels |
| `mkcd <name>` | create directory and cd into it |
| `z <dir>` | smart jump (zoxide — learns from usage) |

---

## File Listing (eza)

| Alias | Does |
|---|---|
| `ls` | eza with icons and directory-first sorting |
| `ll` | detailed list with git status per file |
| `la` | same but shows all hidden files |
| `lt` | tree view 2 levels deep |
| `lta` | tree view 3 levels deep including hidden |

---

## File Operations

| Alias / Function | Does |
|---|---|
| `cp` | copy with prompt and verbose output |
| `mv` | move with prompt and verbose output |
| `rm` | delete with prompt and verbose output |
| `cat <file>` | view with syntax highlighting (bat) |
| `grep <term>` | fast search with ripgrep |
| `extract <file>` | extract any archive format automatically |
| `dirsize` | visual disk usage tree (dust) |

---

## System and Monitoring

| Alias / Function | Does |
|---|---|
| `sysinfo` | full system overview — host, OS, CPU, GPU, memory, disk |
| `top` / `htop` | btop TUI resource monitor |
| `du` | dust visual disk usage |
| `ports` | list all listening ports |
| `port <n>` | what process is using this port? |
| `path` | print PATH entries numbered one per line |
| `please` | rerun last command with sudo |
| `myip` | your public IP address |
| `localip` | your local IP address |
| `ping` | ping 5 times then stop |
| `now` | current timestamp |
| `weather` | weather in terminal (wttr.in) |

---

## Git

| Alias / Function | Does |
|---|---|
| `gs` | short status with branch info |
| `ga` | stage all changes in current dir |
| `gaa` | stage all including deletions |
| `gc "msg"` | commit with message |
| `gca` | amend last commit |
| `gp` | push to origin |
| `gpf` | force push safely (fails if remote changed) |
| `gl` | visual branch graph |
| `glo` | last 20 commits one line each |
| `gb` | list local branches |
| `gba` | list all branches including remote |
| `gco <branch>` | checkout branch |
| `gcob <branch>` | create and checkout new branch |
| `gd` | diff unstaged changes |
| `gds` | diff staged changes |
| `gst` | stash changes |
| `gstp` | pop stash |
| `gfetch` | fetch all remotes, prune deleted |
| `gclone <url>` | clone repo and cd into it immediately |
| `gclean` | remove local branches merged into main |

---

## Docker

| Alias / Function | Does |
|---|---|
| `dps` | running containers (name, status, ports) |
| `dpsa` | all containers including stopped |
| `dstart` | start a stopped container |
| `dstop` | stop a running container |
| `dstopall` | stop ALL running containers |
| `drmall` | remove ALL stopped containers |
| `dlogs` | follow container logs in real time |
| `dexec` | exec into running container |
| `dimages` | list local images |
| `dbuild` | build image with tag |
| `dc` | docker compose |
| `dcup` | start compose stack detached |
| `dcdown` | stop compose stack |
| `dclogs` | follow all compose service logs |
| `dcps` | show compose service status |
| `dprune` | remove stopped containers and dangling images |
| `dclean` | full nuclear clean — removes everything unused |
| `dsh <name>` | smart shell into container (bash or sh) |
| `dip <name>` | get container IP address |
| `denv <name>` | show container environment variables |
| `dstats` | live resource usage for all containers |

---

## Python

| Alias / Function | Does |
|---|---|
| `py` | python3 |
| `pip` | pip3 |
| `pyv` | python3 --version |
| `mkvenv` | create .venv and activate immediately |
| `activate` | smart venv activator (checks .venv, venv, env) |
| `pipreqs` | freeze requirements.txt |
| `pipinstall` | install from requirements.txt |
| `pyserve` | HTTP server in current directory |
| `pypath` | show Python module search path |

---

## Go

| Alias / Function | Does |
|---|---|
| `gor` | go run . |
| `gorw` | go run with air (live reload) |
| `gob` | go build |
| `goba` | go build ./... |
| `got` | go test ./... |
| `gotv` | go test verbose |
| `gomod` | go mod tidy |
| `govet` | go vet ./... |
| `golint` | staticcheck ./... |
| `gocover` | coverage report in browser |

---

## Rust

| Alias / Function | Does |
|---|---|
| `cr` | cargo run |
| `crr` | cargo run --release |
| `cb` | cargo build |
| `cbr` | cargo build --release |
| `ct` | cargo test |
| `cc` | cargo check (fast syntax check) |
| `ccl` | cargo clippy (linter) |
| `cf` | cargo fmt |
| `cdoc` | generate and open docs |

---

## Node / Bun

| Alias | Does |
|---|---|
| `nrd` | npm run dev |
| `nrb` | npm run build |
| `nrt` | npm run test |
| `ni` | npm install |
| `brd` | bun run dev |
| `bi` | bun install |
| `pn` | pnpm |
| `pni` | pnpm install |
| `pnrd` | pnpm run dev |

---

## C / C++

| Alias / Function | Does |
|---|---|
| `cc` | gcc with -Wall -Wextra |
| `cpp` | g++ with -Wall -Wextra -std=c++17 |
| `crun <file>` | compile and run a C file immediately |
| `cpprun <file>` | compile and run a C++ file immediately |
| `mkdebug` | cmake configure debug build |
| `mkrelease` | cmake configure release build |
| `mkbuild` | cmake --build build |
| `memcheck` | valgrind memory leak detection |

---

## Terraform

| Alias / Function | Does |
|---|---|
| `tfi` | terraform init |
| `tfp` | terraform plan |
| `tfa` | terraform apply |
| `tfd` | terraform destroy |
| `tff` | terraform fmt -recursive |
| `tfv` | terraform validate |
| `tfstate` | list all resources in state |
| `tfworkspace` | interactive workspace switcher (fzf) |
| `tfprotect` | safe destroy with double confirmation |

---

## Tmux

| Alias / Function | Does |
|---|---|
| `ta <name>` | attach to session or create it |
| `tn <name>` | create new named session |
| `tls` | list all sessions |
| `tks <name>` | kill session by name |
| `tdev` | open dev layout (editor + terminal + logs) |
| `tllm` | open LLM layout (model pane + work pane) |

---

## AWS

| Alias / Function | Does |
|---|---|
| `awswho` | who am I logged in as? |
| `awsp <profile>` | switch AWS profile |
| `awsprofile` | interactive profile switcher (fzf) |
| `ec2ls` | list all EC2 instances as table |
| `s3ls` | list all S3 buckets |
| `s3cp` | copy file to/from S3 |

---

## Your LLM CLI

| Alias / Function | Does |
|---|---|
| `ask` | shortcut for llm |
| `llmfile <file> "prompt"` | send file contents to your LLM |
| `llmcmd "cmd" "prompt"` | run command and pipe output to LLM |
| `llmdir "prompt"` | send all files in current dir to LLM |
| `llmdiff` | explain current git diff |
| `llmerror` | explain last command error |

---

## System Maintenance

| Alias | Does |
|---|---|
| `update` | sudo dnf upgrade --refresh -y |
| `clean` | remove orphaned packages and cache |
| `install` | sudo dnf install -y |
| `remove` | sudo dnf remove -y |
| `search` | dnf search |
