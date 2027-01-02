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
    # starship.toml's custom modules read the last command's exit code and duration from $LAST_EXIT_CODE and $CMD_DURATION_MS.
    # starship's own hook sets them as shell variables (the prompt is drawn after all the hooks): export them, from a hook after it.
    _starship_vars() { export LAST_EXIT_CODE=${STARSHIP_CMD_STATUS:-0} CMD_DURATION_MS=${STARSHIP_DURATION:-0}; }
    precmd_functions+=(_starship_vars)

    # starship.toml's vi mode bars show when $STARSHIP_VI_NORMAL, $STARSHIP_VI_VISUAL or $STARSHIP_VI_OVERTYPE is set.
    # Before each redraw, work out the mode, and when it changed, export its variable and redraw the prompt.
    # Visual is normal mode with a selection (REGION_ACTIVE); overtype is insert mode with overwrite on (ZLE_STATE).
    _starship_vi_mode() {
        local mode=insert
        if [[ $KEYMAP == vicmd ]]; then
            if ((REGION_ACTIVE)); then mode=visual; else mode=normal; fi
        elif [[ $ZLE_STATE == *overwrite* ]]; then
            mode=overtype
        fi
        [[ $mode == $_starship_vi_mode_shown ]] && return
        _starship_vi_mode_shown=$mode
        unset STARSHIP_VI_NORMAL STARSHIP_VI_VISUAL STARSHIP_VI_OVERTYPE
        case $mode in
        normal) export STARSHIP_VI_NORMAL=1 ;;
        visual) export STARSHIP_VI_VISUAL=1 ;;
        overtype) export STARSHIP_VI_OVERTYPE=1 ;;
        esac
        zle reset-prompt
    }
    autoload -Uz add-zle-hook-widget
    add-zle-hook-widget line-pre-redraw _starship_vi_mode
    # Each new command line starts in insert mode.
    _starship_vi_mode_reset() {
        _starship_vi_mode_shown=insert
        unset STARSHIP_VI_NORMAL STARSHIP_VI_VISUAL STARSHIP_VI_OVERTYPE
    }
    precmd_functions+=(_starship_vi_mode_reset)
fi

# The plugins that must come after everything else (fzf-tab, autosuggestions, syntax-highlighting), installed by Home Manager.
if [ -f "${XDG_DATA_HOME:-$HOME/.local/share}/zsh/nix-plugins-after.zsh" ]; then
    source "${XDG_DATA_HOME:-$HOME/.local/share}/zsh/nix-plugins-after.zsh"
fi
