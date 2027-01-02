# Starship prompt.
# After oh-my-zsh: vi-mode and starship both use the keymap-switch hook (zle-keymap-select), and starship's init only keeps an existing one, so vi-mode must come first.
if (( $+commands[starship] )); then
    export STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"
    eval "$(starship init zsh)"
    # starship.toml's custom modules read the last command's exit code and duration from $LAST_EXIT_CODE and $CMD_DURATION_MS.
    # starship's own hook sets them as shell variables (the prompt is drawn after all the hooks): export them, from a hook after it.
    _starship_vars() { export LAST_EXIT_CODE=${STARSHIP_CMD_STATUS:-0} CMD_DURATION_MS=${STARSHIP_DURATION:-0}; }
    precmd_functions+=(_starship_vars)
fi

