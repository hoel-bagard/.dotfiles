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

# Starship prompt.
# After oh-my-zsh: vi-mode and starship both use the keymap-switch hook (zle-keymap-select), and starship's init only keeps an existing one, so vi-mode must come first.
if (( $+commands[starship] )); then
    export STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"
    eval "$(starship init zsh)"
    # starship.toml's custom modules read the last command's exit code and duration from $LAST_EXIT_CODE and $CMD_DURATION_MS, which nushell sets.
    # Set them here too, first thing before each prompt (starship records the command's start time in $STARSHIP_START_TIME, and unsets it once used).
    # It returns the same status, so the hooks after it still see the real one.
    _starship_vars() {
        local exit_code=$?
        export LAST_EXIT_CODE=$exit_code
        if [[ -n ${STARSHIP_START_TIME-} ]]; then
            # An integer variable: the float milliseconds get truncated.
            local -i now=$(( EPOCHREALTIME * 1000 ))
            export CMD_DURATION_MS=$(( now - STARSHIP_START_TIME ))
        else
            export CMD_DURATION_MS=0
        fi
        return $exit_code
    }
    precmd_functions=(_starship_vars $precmd_functions)
fi

# The plugins that must come after everything else (fzf-tab, autosuggestions, syntax-highlighting), installed by Home Manager.
if [ -f "${XDG_DATA_HOME:-$HOME/.local/share}/zsh/nix-plugins-after.zsh" ]; then
    source "${XDG_DATA_HOME:-$HOME/.local/share}/zsh/nix-plugins-after.zsh"
fi
