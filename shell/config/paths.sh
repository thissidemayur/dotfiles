# ========================
# paths.sh — Directory Variables and Navigation Shortcuts
# ========================
# PURPOSE : Define where your important directories live, then create
#           aliases to jump to them instantly.
# RULE    : Directory variables live here. The cd aliases that use them
#           live here too — they are tightly coupled, so they stay together.
# WHY SEPARATE FROM aliases.sh: aliases.sh contains command shortcuts.
#           This file contains your personal directory map — it changes
#           whenever your project structure changes, completely independently
#           of your command aliases.
# WHY $HOME NOT ~: tilde only expands when unquoted at start of a word.
#           Inside quotes "~/foo" is a literal string. $HOME always expands.
# EDIT    : When you start a new project or semester, add its path here.
#           Pattern: VARIABLE="$PARENT/dirname" then alias name="cd $VARIABLE"
# ========================

# ========================
# System Directories
# ========================
# These are standard Linux/XDG directories — same on every machine.
# Defined as variables so other scripts can reference them programmatically.

DOCUMENTS="$HOME/Documents"
DOWNLOADS="$HOME/Downloads"
MUSIC="$HOME/Music"
PICTURES="$HOME/Pictures"
VIDEOS="$HOME/Videos"
DESKTOP="$HOME/Desktop"
SCRIPTS="$HOME/.scripts"

# --- System directory shortcuts ---
alias docs="cd $DOCUMENTS"
alias dl="cd $DOWNLOADS"
alias music="cd $MUSIC"
alias pics="cd $PICTURES"
alias vids="cd $VIDEOS"
alias desktop="cd $DESKTOP"
alias scripts="cd $SCRIPTS"

# ========================
# Personal Root
# ========================
# Everything under Documents/mayur — your personal workspace root.
# WHY A VARIABLE: every path below depends on this one.
# Change MAYUR_ROOT and every alias below automatically updates.
# This is the same principle as a base URL in a config file —
# one change propagates everywhere.

MAYUR_ROOT="$DOCUMENTS/mayur"

# ========================
# Core Workspace Directories
# ========================

PROJECTS="$MAYUR_ROOT/projects"
LPU="$MAYUR_ROOT/lpu"
CODEBOOK="$MAYUR_ROOT/codeBook"
NOTES="$MAYUR_ROOT/notes"
CERTIFICATES="$MAYUR_ROOT/certificates"
RESUME="$MAYUR_ROOT/resume"
PERSONAL="$MAYUR_ROOT/personal"

# --- Core workspace shortcuts ---
alias projects="cd $PROJECTS"
alias lpu="cd $LPU"
alias codebook="cd $CODEBOOK"
alias notes="cd $NOTES"
alias certs="cd $CERTIFICATES"
alias resume="cd $RESUME"
alias personal="cd $PERSONAL"

# ========================
# Projects — by architecture type
# ========================
# WHY SPLIT BY ARCHITECTURE: monolithic and microservice projects have
# completely different folder structures, tooling, and deployment patterns.
# Keeping them separate makes it obvious what kind of codebase you're entering.

MONOLITHIC="$PROJECTS/monolithic"
MICROSERVICE="$PROJECTS/microservice"

alias monolithic="cd $MONOLITHIC"
alias microservice="cd $MICROSERVICE"

# --- Monolithic sub-projects ---
MERN="$MONOLITHIC/mern"
NEXTJS="$MONOLITHIC/nextjs"
GOLANG_PROJ="$MONOLITHIC/golang"

alias mern="cd $MERN"
alias nextjs="cd $NEXTJS"
alias goproject="cd $GOLANG_PROJ"

# ========================
# LPU — University
# ========================

LPU_5TH="$LPU/5thSem"
LPU_6TH="$LPU/6thSem"

alias 5thsem="cd $LPU_5TH"
alias 6thsem="cd $LPU_6TH"

# ========================
# CodeBook — Learning and Reference
# ========================
# Your personal knowledge base — one directory per domain.
# WHY THIS STRUCTURE: separating learning by domain means you always
# know where to put new notes, and where to find old ones.

DEVOPS_CB="$CODEBOOK/devops"
BLOCKCHAIN_CB="$CODEBOOK/blockchain"
DSA_CB="$CODEBOOK/dsa"
GENAI_CB="$CODEBOOK/GenAI"
LANGUAGE_CB="$CODEBOOK/language"
SYSTEM_DESIGN_CB="$CODEBOOK/systemDesign"
DEVOPS_SYS="$CODEBOOK/devops-engineering-systems"
GO_SYS="$CODEBOOK/go-systems-workspace"

alias devops="cd $DEVOPS_CB"
alias blockchain="cd $BLOCKCHAIN_CB"
alias dsa="cd $DSA_CB"
alias genai="cd $GENAI_CB"
alias language="cd $LANGUAGE_CB"
alias sys_design="cd $SYSTEM_DESIGN_CB"
alias devops_sys="cd $DEVOPS_SYS"
alias go_sys="cd $GO_SYS"

# ========================
# Dotfiles — the repo we're building right now
# ========================
# WHY THIS ALIAS: you will edit these files constantly.
# One word gets you to your config repo from anywhere.

DOTFILES="$HOME/dotfiles"
alias dotfiles="cd $DOTFILES"
alias dots="cd $DOTFILES"

# ========================
# Quick config file shortcuts
# ========================
# WHY: editing config files is something you do many times per week.
# These aliases open the file directly in your editor — no cd needed.
# Pattern: e<shortname> = edit that config file

alias ezsh="$EDITOR $HOME/.zshrc"
alias ebash="$EDITOR $HOME/.bashrc"
alias ecommon="$EDITOR $HOME/.commonshell.sh"
alias eenv="$EDITOR $DOTFILES/shell/config/env.sh"
alias ealiases="$EDITOR $DOTFILES/shell/config/aliases.sh"
alias efunctions="$EDITOR $DOTFILES/shell/config/functions.sh"
alias epaths="$EDITOR $DOTFILES/shell/config/paths.sh"
alias egit="$EDITOR $DOTFILES/git/gitconfig"
