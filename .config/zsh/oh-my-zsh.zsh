# Because why use only zinit when you can have two plugins managers ?
# Standard plugins can be found in $ZSH/plugins/
# vi-mode does not work properly when installed through zinit.
plugins=(
    vi-mode
)
# Only set $ZSH is it hasn't be set already (Nix sets it separately).
if [ -z "$ZSH" ]; then
    if [ -f $HOME/.oh-my-zsh/oh-my-zsh.sh ]; then
        export ZSH="${HOME}/.oh-my-zsh"
    else
        export ZSH="${XDG_DATA_HOME}/.oh-my-zsh"
    fi
fi
source $ZSH/oh-my-zsh.sh
