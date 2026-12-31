# Standard plugins can be found in $ZSH/plugins/
# vi-mode is in oh-my-zsh's own plugin list: it didn't work properly when loaded through zinit.
plugins=(
    vi-mode
)
# $ZSH (oh-my-zsh's location) is set by the Nix plugins, so oh-my-zsh is only there with Home Manager.
if [ -n "$ZSH" ]; then
    source $ZSH/oh-my-zsh.sh
fi
