# ========================
# tools/terraform.sh — Terraform
# ========================
# PURPOSE : Terraform aliases to make IaC workflow faster.
# WHY SEPARATE FILE: Terraform commands are long and you type them
#   constantly. Also terraform has workspace and state concepts that
#   benefit from dedicated helper functions.
# LEARNING NOTE: terraform workflow is always:
#   init → plan → apply (never skip plan before apply)
# ========================

# --- Guard: skip if terraform not installed ---
command -v terraform > /dev/null 2>&1 || return 0

# --- Core workflow aliases ---
# The standard terraform workflow in order:
# 1. tfi  : initialize — download providers, set up backend
# 2. tfp  : plan — show what WILL change (always read this carefully)
# 3. tfa  : apply — actually make the changes
# 4. tfd  : destroy — tear everything down (dangerous — always confirm)
alias tf='terraform'
alias tfi='terraform init'
alias tfiu='terraform init -upgrade'      # init + upgrade providers to latest
alias tfp='terraform plan'
alias tfpa='terraform plan -out=tfplan'   # save plan to file (more reproducible)
alias tfa='terraform apply'
alias tfaa='terraform apply -auto-approve' # skip confirmation (use carefully)
alias tfd='terraform destroy'
alias tfda='terraform destroy -auto-approve' # dangerous — no confirmation prompt
alias tff='terraform fmt -recursive'      # format all .tf files
alias tfv='terraform validate'            # validate config syntax
alias tfo='terraform output'              # show output values
alias tfs='terraform show'               # show current state
alias tfstate='terraform state list'     # list all resources in state

# --- Workspace management ---
# Workspaces let you have dev/staging/prod from the same config
alias tfwls='terraform workspace list'           # list workspaces
alias tfwshow='terraform workspace show'         # current workspace
alias tfwdev='terraform workspace select dev'    # switch to dev
alias tfwstag='terraform workspace select staging'
alias tfwprod='terraform workspace select prod'

# --- tfworkspace: interactive workspace switcher with fzf ---
# Usage: tfworkspace
tfworkspace() {
  if command -v fzf > /dev/null 2>&1; then
    local ws
    ws=$(terraform workspace list | tr -d '* ' | fzf --prompt="Select workspace: ")
    [ -n "$ws" ] && terraform workspace select "$ws"
  else
    terraform workspace list
  fi
}

# --- Safety wrapper for destroy ---
# tfprotect: confirm twice before destroying (production safeguard)
# Usage: tfprotect destroy
tfprotect() {
  echo "WARNING: You are about to run: terraform $*"
  echo "Current workspace: $(terraform workspace show)"
  confirm "Are you absolutely sure?" && terraform "$@"
}
