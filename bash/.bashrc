#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias vim='nvim'
alias dc='cd'
alias m='man'
PS1='[\u@\h \W]\$ '
EDITOR='nvim'

# Created by `pipx` on 2026-05-19 14:27:01
export PATH="$PATH:/home/destinn/.local/bin"

# Use managed Happ startup and stale-lock recovery.
alias happ='/home/destinn/.local/bin/happ'

eval "$(fzf --bash)"

#eval "$(ssh-agent -s)"
