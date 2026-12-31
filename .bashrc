# Do not put duplicate lines or lines starting with space in the history.
HISTCONTROL=ignoreboth
# Set the bash history length
HISTSIZE=10000
HISTFILESIZE=20000

# Shell behavior, see the documentation for more: https://www.gnu.org/software///bash/manual/bash.html
shopt -s histappend   # Append to the history file, don't overwrite it
shopt -s checkwinsize # Update window size after each command (update the values of LINES and COLUMNS if necessary). On by default.
shopt -s cdspell      # Autocorrect typos in path names when using cd.
shopt -s cmdhist      # Save multi-line commands as one command. On by default.
shopt -s dirspell     # Attempt spelling correction on directory names during word completion if the directory name initially supplied does not exist.
shopt -s globstar     # ** pattern for recursive matches

# Color prompt
PS1='\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '

# Prompt: starship (installed by Home Manager), the same as in zsh. Without it, the prompt above.
if command -v starship >/dev/null; then
    export STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"
    eval "$(starship init bash)"
    # starship.toml's custom.status shows the last exit code from $LAST_EXIT_CODE, which nushell sets: set it here too, first in PROMPT_COMMAND.
    # It returns the same status, so starship still sees the real one.
    _last_exit_code() { export LAST_EXIT_CODE=$?; return $LAST_EXIT_CODE; }
    PROMPT_COMMAND="_last_exit_code;${PROMPT_COMMAND}"
fi
