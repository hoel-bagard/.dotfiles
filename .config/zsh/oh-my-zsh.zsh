# Standard plugins can be found in $ZSH/plugins/
# vi-mode does not work properly when installed through zinit.
plugins=(
    vi-mode
)
# $ZSH (oh-my-zsh's location) is set by the Nix plugins, so oh-my-zsh is only there with Home Manager.
# oh-my-zsh runs compinit itself; without it, run it here, so completions still work.
if [ -n "$ZSH" ]; then
    source $ZSH/oh-my-zsh.sh
else
    autoload -Uz compinit && compinit
fi
