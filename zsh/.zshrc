# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"
source $ZSH/oh-my-zsh.sh

# ZSG Thene
ZSH_THEME="robbyrussell"

# ZSH Plugins
plugins=(git)

# Starship Shell Init Script
eval "$(starship init zsh)"

# Akshay's Aliases:
alias cl="clear"