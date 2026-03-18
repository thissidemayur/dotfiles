# ========================
# tools/aws.sh — AWS CLI
# ========================
# PURPOSE : AWS CLI aliases and profile management.
# WHY SEPARATE FILE: AWS config involves sensitive profile names and
#   region settings. One file to update when AWS config changes.
#   Also AWS CLI can be slow to initialize — guard prevents errors
#   on machines where it's not installed.
# ========================

# --- Guard: skip if aws cli not installed ---
command -v aws > /dev/null 2>&1 || return 0

# --- Profile and region ---
# WHY THESE EXPORTS: aws cli checks AWS_PROFILE and AWS_DEFAULT_REGION
#   on every command. Setting defaults here means you don't have to
#   pass --profile and --region every single time.
# Change these to match your main AWS account setup.
export AWS_DEFAULT_REGION="${AWS_DEFAULT_REGION:-ap-south-1}"  # Mumbai — closest to India
export AWS_PROFILE="${AWS_PROFILE:-default}"

# --- Profile switching ---
# awsp: switch AWS profile (Usage: awsp myprofile)
# awsprofile: interactive profile switcher using fzf
awsp() {
  export AWS_PROFILE="${1:?Usage: awsp <profile-name>}"
  echo "Switched to AWS profile: $AWS_PROFILE"
  aws sts get-caller-identity 2>/dev/null \
    && echo "Identity verified" \
    || echo "Warning: could not verify identity"
}

# awsprofile: fuzzy pick a profile if fzf is available
awsprofile() {
  if command -v fzf > /dev/null 2>&1; then
    local profile
    profile=$(aws configure list-profiles | fzf --prompt="Select AWS profile: ")
    [ -n "$profile" ] && awsp "$profile"
  else
    aws configure list-profiles
    echo "Install fzf for interactive selection: sudo dnf install fzf"
  fi
}

# --- Identity and account ---
alias awswho='aws sts get-caller-identity'          # who am I logged in as?
alias awsregion='echo $AWS_DEFAULT_REGION'          # what region am I using?
alias awsprofiles='aws configure list-profiles'     # list all configured profiles

# --- EC2 ---
alias ec2ls='aws ec2 describe-instances \
  --query "Reservations[].Instances[].[InstanceId,State.Name,PublicIpAddress,Tags[?Key==\`Name\`].Value|[0]]" \
  --output table'                                   # list all EC2 instances as table

# --- S3 ---
alias s3ls='aws s3 ls'                              # list all buckets
alias s3cp='aws s3 cp'                              # copy file to/from S3
alias s3sync='aws s3 sync'                          # sync directory to/from S3
# Usage: s3cp myfile.txt s3://mybucket/myfile.txt
#        s3sync ./dist s3://mybucket/dist

# --- CloudWatch Logs ---
alias cwlogs='aws logs describe-log-groups \
  --query "logGroups[].logGroupName" --output table' # list all log groups

# --- ECS ---
alias ecsls='aws ecs list-clusters --output table'  # list ECS clusters
