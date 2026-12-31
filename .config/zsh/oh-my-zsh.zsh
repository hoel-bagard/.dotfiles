# Standard plugins can be found in $ZSH/plugins/
# vi-mode is loaded by oh-my-zsh itself, not with the other plugins (it doesn't work properly that way).
plugins=(
    vi-mode
)
# $ZSH (oh-my-zsh's location) is set by the Nix plugins, so oh-my-zsh is only there with Home Manager.
if [ -n "$ZSH" ]; then
    source $ZSH/oh-my-zsh.sh
fi
