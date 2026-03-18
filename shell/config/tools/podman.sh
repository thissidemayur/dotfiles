# ========================
# tools/podman.sh — Podman
# ========================
# PURPOSE : Podman aliases for rootless container workflows.
# WHY BOTH DOCKER AND PODMAN: you use Docker for DMR (requires Docker daemon)
#   and Podman for everything else (rootless, no daemon, Fedora native).
#   Rule of thumb: DMR and docker-compose → docker.sh
#                  Everything else, personal containers → podman
# DIFFERENCE FROM DOCKER: Podman is daemonless — no background service needed.
#   Containers run as your user. More secure by default on Fedora.
# ========================

# --- Guard: skip if podman not installed ---
command -v podman > /dev/null 2>&1 || return 0

# --- Container listing ---
alias pps='podman ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'
alias ppsa='podman ps -a --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'

# --- Lifecycle ---
alias pstart='podman start'
alias pstop='podman stop'
alias prestart='podman restart'
alias pstopall='podman stop $(podman ps -q)'
alias prmall='podman rm $(podman ps -a -q)'

# --- Exec and logs ---
alias pexec='podman exec -it'
alias plogs='podman logs -f'
alias pinspect='podman inspect'

# --- Images ---
alias pimages='podman images'
alias prmi='podman rmi'
alias ppull='podman pull'
alias pbuild='podman build -t'

# --- Podman Compose ---
alias pc='podman compose'
alias pcup='podman compose up -d'
alias pcdown='podman compose down'
alias pclogs='podman compose logs -f'
alias pcps='podman compose ps'
alias pcbuild='podman compose build'

# --- Cleanup ---
alias pprune='podman system prune -f'
alias ppruneall='podman system prune -af'

# --- psh: shell into a running container ---
# Usage: psh mycontainer
psh() {
  podman exec -it "$1" /bin/sh -c \
    "which bash > /dev/null 2>&1 && bash || sh"
}
