# Standard plugins can be found in $ZSH/plugins/
# vi-mode does not work properly when installed through zinit.
plugins+=(
    vi-mode
)
# $ZSH (oh-my-zsh's location) is set by the Nix plugins, so oh-my-zsh is only there with Home Manager.
if [ -n "$ZSH" ]; then
    source $ZSH/oh-my-zsh.sh
else
    # Run compinit manually if oh-my-zsh isn't available, so completions still work.
    autoload -Uz compinit && compinit
fi
