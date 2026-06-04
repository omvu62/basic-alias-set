# shellcheck shell=bash
# Basic alias set for ls, grep, git and dig. Source from ~/.bashrc.
# Everything here is interactive; nothing leaks into child shells.

# --- listing ---------------------------------------------------------------
alias ls='ls --color=auto'
alias ll='ls -alF'
alias la='ls -A'
alias lt='ls -alFt'
alias l='ls -CF'

# --- search ----------------------------------------------------------------
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'
alias pg='ps aux | grep -i'
alias ports='ss -tulpn'

# --- git -------------------------------------------------------------------
alias gs='git status -sb'
alias gd='git diff --stat'
alias gds='git diff --stat --staged'
alias ga='git add'
alias gaa='git add -A'
alias gc='git commit -m'
alias gca='git commit --amend --no-edit'
alias gp='git push'
alias gl='git log --oneline --decorate -n 20'
alias gco='git checkout'
alias gb='git branch -vv'
alias grs='git restore --staged'

# --- dns records -----------------------------------------------------------
alias dnsa='dig +short A'
alias dnsaaaa='dig +short AAAA'
alias dnsmx='dig +short MX'
alias dnstxt='dig +short TXT'
alias dnsns='dig +short NS'
alias dnstrace='dig +trace'

# --- history ---------------------------------------------------------------
export HISTCONTROL=ignoreboth
export HISTSIZE=5000
