# Keep fastfetch before the Powerlevel10k instant prompt.
if (( $+commands[fastfetch] )); then
    fastfetch
fi

# Powerlevel10k, keep it here.
source $HOME/.config/zsh/p10k.zsh

# Set environment variables/settings.
source $HOME/.config/zsh/env.zsh

# Edit the current command line in neovim.
autoload -z edit-command-line
zle -N edit-command-line
bindkey "^x^e" edit-command-line

# Enable zmv
autoload -Uz zmv
alias zcp='zmv -C'  # Copy with patterns

# Load the plugins, installed by Home Manager (the first part: the rest comes at the end). Without it, zsh runs without plugins.
if [ -f "${XDG_DATA_HOME:-$HOME/.local/share}/zsh/nix-plugins.zsh" ]; then
    source "${XDG_DATA_HOME:-$HOME/.local/share}/zsh/nix-plugins.zsh"
fi

# Source oh-my-zsh and load the oh-my-zsh plugins. It also runs compinit (the completion system).
source $HOME/.config/zsh/oh-my-zsh.zsh

# Set-up various tools.
source $HOME/.config/zsh/tools/direnv.zsh
# if (( $+commands[pyenv] )); then
#     source $HOME/.config/zsh/tools/pyenv.zsh
# fi
source $HOME/.config/zsh/tools/zoxide.zsh
source $HOME/.config/zsh/tools/fzf.zsh  # Keep fzf after zoxide.

# Source my own aliases.
source $HOME/.config/zsh/aliases.zsh

# Source hitachi dotfiles if on work PC.
if [ -f $HOME/.config/hitachi-dotfiles/hitachi_aliases.zsh ]; then
    source $HOME/.config/hitachi-dotfiles/hitachi_aliases.zsh
    source $HOME/.config/hitachi-dotfiles/proxy-commands.zsh
fi

if [ -f $HOME/.config/xc-dotfiles/aliases.zsh ]; then
    source $HOME/.config/xc-dotfiles/aliases.zsh
fi

# The plugins that must come after everything else (fzf-tab, autosuggestions, syntax-highlighting), installed by Home Manager.
if [ -f "${XDG_DATA_HOME:-$HOME/.local/share}/zsh/nix-plugins-after.zsh" ]; then
    source "${XDG_DATA_HOME:-$HOME/.local/share}/zsh/nix-plugins-after.zsh"
fi

typeset -g POWERLEVEL9K_INSTANT_PROMPT=quiet
