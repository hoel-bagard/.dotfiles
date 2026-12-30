# Zsh history options.
HISTSIZE=100000
SAVEHIST=$HISTSIZE
HISTFILE=~/.zsh_history
HIST_STAMPS="%y/%m/%d %T"
HISTDUP=erase  # erase duplicates within history file.
setopt appendhistory  # append to history instead of overwriting it.
setopt share_history  # share command history data
setopt hist_ignore_space  # A command starting with a space will not be written to the history file.
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups  # ignore duplicated commands history list
setopt hist_find_no_dups

# Spelling correction   ("correctall" corrects commands and all arguments, "correct" corrects only commands)
setopt correct

# Export environment variables
export $(envsubst < $HOME/.env)

# Use nvim instead of colored-man-pages.
if (( ${+commands[nvim]} )); then
    export MANPAGER='nvim +Man!'
elif (( ${+commands[vim]} )); then
    export MANPAGER="vim +MANPAGER --not-a-term -"
elif (( ${+commands[less]} )); then
    export MANPAGER="less --incsearch"
fi

# Japanese inputs
export GTK_IM_MODULE=fcitx
export QT_IM_MODULE=fcitx
export XMODIFIERS=@im=fcitx

# To sign commits with git(hub)
export GPG_TTY=$TTY

# User binaries
export PATH="$HOME/.local/bin:$PATH"

# Load Home Manager's environment variables (e.g. where programs installed with Nix find their locales and data).
# Home Manager writes them to a script, hm-session-vars.sh. It only loads that script itself when it also manages the zsh config, which it doesn't here (.zshrc comes from these dotfiles).
# The script is in ~/.nix-profile with standalone Home Manager (Arch, work servers), or in /etc/profiles with NixOS (the homelab). Without Home Manager, neither file exists and nothing is loaded.
for hm_vars in "$HOME/.nix-profile/etc/profile.d/hm-session-vars.sh" "/etc/profiles/per-user/$USER/etc/profile.d/hm-session-vars.sh"; do
    [ -f "$hm_vars" ] && source "$hm_vars" && break
done
unset hm_vars
# My utils scripts/commands.
export PATH="$HOME/.local/bin/scripts:$PATH"
# To be able to use binaries installed through cargo.
export PATH="$HOME/.cargo/bin:$PATH"
# rg does not look for a specific config file by default, it must be explicitly set.
export RIPGREP_CONFIG_PATH="$HOME/.config/ripgrep/config"
# Because by default Claude Code expects config to be in ~/.claude
export CLAUDE_CONFIG_DIR="$HOME/.config/claude-code"

# Disable zsh auto-correct for the following words / regex.
CORRECT_IGNORE_FILE=".*"

# Keybindings
bindkey '^y' autosuggest-accept
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward

# Define pager dependant on what is available (less or more)
if (( ${+commands[bat]} )); then
    export PAGER='bat'
    # Uncomment below to use less as a pager
    export LESS='-FRSX'
    export BAT_PAGER="less -iRx4"
    # Uncomment below to disable pager
    # export LESS=''
    # export BAT_PAGER=""
elif (( ${+commands[less]} )); then
    export PAGER='less'
    export LESS='-iRx4'
elif (( ${+commands[more]} )); then
    export PAGER='more'
fi
