if (( $+commands[fzf] )); then
    source <(fzf --zsh)
else
   echo "Warning: fzf needs to be installed for the auto-complete suggestions to work properly"
fi
# The two options below are to have a folder preview when doing cd.
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color $realpath'
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color $realpath'
