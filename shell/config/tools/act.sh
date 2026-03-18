# ========================
# tools/act.sh — GitHub Actions Local Runner
# ========================
# PURPOSE : Run GitHub Actions workflows locally using act.
# WHY: pushing to GitHub to test a workflow change wastes time.
#   act runs your .github/workflows/*.yml locally using Docker.
# REQUIREMENT: Docker must be running (act uses Docker to run job containers)
# ========================

# --- Guard: skip if act not installed ---
command -v act > /dev/null 2>&1 || return 0

# --- Core aliases ---
# act runs the default push event by default
alias actls='act --list'               # list all available workflows and jobs
alias actdry='act --dryrun'            # show what would run without running it

# --- Run specific events ---
alias actpush='act push'               # simulate a push event
alias actpr='act pull_request'         # simulate a pull request event
alias actwd='act workflow_dispatch'    # simulate manual trigger

# --- actjob: run a specific job by name ---
# Usage: actjob build
#        actjob test
actjob() {
  act --job "${1:?Usage: actjob <job-name>}"
}

# --- actworkflow: run a specific workflow file ---
# Usage: actworkflow .github/workflows/ci.yml
actworkflow() {
  act --workflows "${1:?Usage: actworkflow <workflow-file>}"
}
