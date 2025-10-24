# Loads all of my custom aliases
# This file loaded via the .zshrc file
alias ls="ls --color=auto"
alias ll="ls -laFh --color=auto"
alias grep="grep --color=auto"
alias c="clear"
alias n="nano"
alias v="nvim"
alias pau="sudo pacman -Syu && yay -Syu"
alias fv="fzf --style full --preview 'bat --color=always {}' --bind 'enter:become(nvim {+})'"
alias .=source
