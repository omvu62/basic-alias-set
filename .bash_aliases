# shellcheck shell=bash
# Basic alias set for ls and grep. Source from ~/.bashrc.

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
