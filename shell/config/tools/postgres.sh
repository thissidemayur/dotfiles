# ========================
# tools/postgres.sh — PostgreSQL
# ========================
# PURPOSE : PostgreSQL client aliases and connection helpers.
# WHY SEPARATE FILE: database connection shortcuts are sensitive and
#   change per project. One file to update when db config changes.
# NOTE: PostgreSQL server is managed by systemd. These aliases are
#   for the CLIENT (psql) not the server daemon.
# ========================

# --- Guard: skip if psql not installed ---
command -v psql > /dev/null 2>&1 || return 0

# --- PostgreSQL service management (Fedora/systemd) ---
alias pgstart='sudo systemctl start postgresql'
alias pgstop='sudo systemctl stop postgresql'
alias pgrestart='sudo systemctl restart postgresql'
alias pgstatus='sudo systemctl status postgresql'

# --- Client shortcuts ---
# pglocal: connect to local postgres as your system user
# pgsu   : connect as postgres superuser
alias pglocal='psql -h localhost -U $USER'
alias pgsu='sudo -u postgres psql'

# --- Database management ---
alias pgls='psql -h localhost -U $USER -c "\l"'     # list all databases
alias pgtables='psql -h localhost -U $USER -c "\dt"' # list tables in current db

# --- pgconnect: connect to a specific database interactively ---
# Usage: pgconnect myapp_dev
# Usage: pgconnect myapp_dev myuser
pgconnect() {
  local db="${1:-postgres}"
  local user="${2:-$USER}"
  psql -h localhost -U "$user" -d "$db"
}

# --- pgdump: dump a database to a timestamped file ---
# Usage: pgdump myapp_dev
# Creates: myapp_dev_2025-01-15_14-30.sql in current directory
pgdump() {
  local db="${1:?Usage: pgdump <database>}"
  local file="${db}_$(date +%Y-%m-%d_%H-%M).sql"
  pg_dump -h localhost -U "$USER" "$db" > "$file"
  echo "Dumped $db → $file"
}

# --- pgrestore: restore a database from a dump file ---
# Usage: pgrestore myapp_dev backup.sql
pgrestore() {
  local db="${1:?Usage: pgrestore <database> <file>}"
  local file="${2:?Usage: pgrestore <database> <file>}"
  psql -h localhost -U "$USER" -d "$db" < "$file"
}
