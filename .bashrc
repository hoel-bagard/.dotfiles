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
# PS1='\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '

# Starship prompt.
if command -v starship >/dev/null; then
	export STARSHIP_CONFIG="$HOME/.config/starship/starship.toml"
	eval "$(starship init bash)"
	# starship.toml's custom modules read the last command's exit code and duration from $LAST_EXIT_CODE and $CMD_DURATION_MS, which nushell sets.
	# Set them here too, first thing before each prompt (starship records the command's start time in $STARSHIP_START_TIME, and unsets it once used).
	# It returns the same status, so starship still sees the real one.
	_starship_vars() {
		local exit_code=$? now
		export LAST_EXIT_CODE=$exit_code
		if [[ -n ${STARSHIP_START_TIME-} ]]; then
			now=${EPOCHREALTIME/[.,]/}
			export CMD_DURATION_MS=$((now / 1000 - STARSHIP_START_TIME))
		else
			export CMD_DURATION_MS=0
		fi
		return $exit_code
	}
	PROMPT_COMMAND="_starship_vars;${PROMPT_COMMAND}"
fi
