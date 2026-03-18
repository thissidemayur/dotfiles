# ========================
# tools/docker.sh — Docker
# ========================
# PURPOSE : Docker aliases and helper functions for container workflows.
# YOUR SETUP: Docker at /usr/local/bin/docker — real Docker daemon (required for DMR)
# WHY SEPARATE FILE: container tooling is heavy and opinionated.
#   Keeping it isolated means you can swap Docker for Podman (or vice versa)
#   by editing one file — nothing else in your config changes.
# WHY NOT ALIAS docker=podman: you use real Docker for DMR which requires
#   the actual Docker daemon. Podman has its own file (podman.sh).
# ========================

# --- Guard: skip if docker not installed ---
command -v docker > /dev/null 2>&1 || return 0

# ========================
# Container Listing
# ========================

# dps  : show RUNNING containers — name, status, ports in clean table
# dpsa : show ALL containers including stopped ones
# WHY TABLE FORMAT: default docker ps output has too many columns and
#   wraps badly. This shows exactly what you need — name, status, ports.
alias dps='docker ps --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'
alias dpsa='docker ps -a --format "table {{.Names}}\t{{.Status}}\t{{.Ports}}"'

# ========================
# Container Lifecycle
# ========================

# dstart   : start a stopped container
# dstop    : stop a running container (sends SIGTERM, waits, then SIGKILL)
# drestart : restart a container (useful when config changes)
# dstopall : stop ALL running containers at once
# drmall   : remove ALL stopped containers (cleanup)
alias dstart='docker start'
alias dstop='docker stop'
alias drestart='docker restart'
alias dstopall='docker stop $(docker ps -q)'
alias drmall='docker rm $(docker ps -a -q)'

# ========================
# Logs and Exec
# ========================

# dlogs : follow container logs in real time — like tail -f
# dexec : open interactive shell inside running container
# Usage: dlogs mycontainer
#        dexec mycontainer bash
alias dlogs='docker logs -f'
alias dexec='docker exec -it'
alias dinspect='docker inspect'

# ========================
# Image Management
# ========================

alias dimages='docker images'           # list all local images
alias drmi='docker rmi'                 # remove specific image
alias dpull='docker pull'               # pull image from registry
alias dpush='docker push'               # push image to registry

# dbuild: build image with a tag
# Usage: dbuild myapp:latest .
#        dbuild myapp:v1.0 .
alias dbuild='docker build -t'

# ========================
# Docker Compose
# ========================
# WHY THESE ALIASES: docker compose commands are the most typed
#   commands in any containerized project. Short aliases = faster workflow.

alias dc='docker compose'               # base shortcut
alias dcup='docker compose up -d'       # start stack in background (detached)
alias dcdown='docker compose down'      # stop and remove containers
alias dcrestart='docker compose restart'# restart all services
alias dclogs='docker compose logs -f'   # follow ALL service logs
alias dcps='docker compose ps'          # show compose service status
alias dcbuild='docker compose build'    # rebuild images
alias dcpull='docker compose pull'      # pull latest images for all services

# dcexec: exec into a specific compose service
# Usage: dcexec api bash
#        dcexec db psql -U postgres
alias dcexec='docker compose exec'

# ========================
# Cleanup
# ========================
# WHY THESE MATTER: Docker silently accumulates gigabytes of unused
#   images, stopped containers, and dangling volumes over time.
#   These commands reclaim disk space.

alias dprune='docker system prune -f'          # remove stopped containers + dangling images
alias dpruneall='docker system prune -af'      # remove ALL unused images (aggressive)
alias dvprune='docker volume prune -f'         # remove unused volumes only
alias dclean='docker system prune -af --volumes' # full nuclear clean — everything unused
# WARNING: dclean removes ALL unused images AND volumes
# Only use when you want a completely fresh start

# ========================
# Docker Functions
# ========================

# --- dsh: smart shell into a running container ---
# WHY: dexec requires typing the full command every time.
#   dsh tries bash first, falls back to sh if bash not available.
#   Works on Alpine (sh only) and Ubuntu/Debian (bash) containers.
# Usage: dsh mycontainer
dsh() {
  docker exec -it "$1" \
    /bin/sh -c "which bash > /dev/null 2>&1 && bash || sh"
}

# --- dip: get the IP address of a running container ---
# WHY: useful when debugging container-to-container networking issues
#   or when you need to hit a container directly without port mapping
# Usage: dip mycontainer
dip() {
  docker inspect "$1" \
    --format='{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}'
}

# --- denv: show environment variables inside a running container ---
# WHY: debugging config issues — confirms what env vars the container
#   actually sees at runtime vs what you think you passed
# Usage: denv mycontainer
denv() {
  docker exec "$1" env | sort
}

# --- dstats: live resource usage for all running containers ---
# WHY: see which container is eating your CPU/memory right now
# Usage: dstats
alias dstats='docker stats --format "table {{.Name}}\t{{.CPUPerc}}\t{{.MemUsage}}"'
