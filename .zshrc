# System summary at each new shell.
if (( $+commands[fastfetch] )); then
    fastfetch
fi

# Set environment variables/settings.
source $HOME/.config/zsh/env.zsh

# Edit the current command line in neovim.
autoload -z edit-command-line
zle -N edit-command-line
bindkey "^x^e" edit-command-line

# Enable zmv
autoload -Uz zmv
alias zcp='zmv -C'  # Copy with patterns

# Load the plugins, installed by Home Manager. Without it, zsh runs without plugins.
if [ -f "${XDG_DATA_HOME:-$HOME/.local/share}/zsh/nix-plugins.zsh" ]; then
    source "${XDG_DATA_HOME:-$HOME/.local/share}/zsh/nix-plugins.zsh"
fi

# Source oh-my-zsh and load the oh-my-zsh plugins. It also runs compinit.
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

# Prompt: starship (installed by Home Manager), configured in ~/.config/starship/starship.toml, shared with bash and nushell.
# After oh-my-zsh: starship keeps vi-mode's keymap hook and adds its own.
if (( $+commands[starship] )); then
    export STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"
    eval "$(starship init zsh)"
    # starship.toml's custom.status shows the last exit code from $LAST_EXIT_CODE, which nushell sets: set it here too, before each prompt.
    # It returns the same status, so the hooks after it still see the real one.
    _last_exit_code() { export LAST_EXIT_CODE=$?; return $LAST_EXIT_CODE; }
    precmd_functions=(_last_exit_code $precmd_functions)
fi

# The plugins that must come after everything else (fzf-tab, autosuggestions, syntax-highlighting), installed by Home Manager.
if [ -f "${XDG_DATA_HOME:-$HOME/.local/share}/zsh/nix-plugins-after.zsh" ]; then
    source "${XDG_DATA_HOME:-$HOME/.local/share}/zsh/nix-plugins-after.zsh"
fi
