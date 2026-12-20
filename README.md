# My dotfiles

## Install

This way of doing is taken from [this hacker news thread](https://news.ycombinator.com/item?id=11071754).

```zsh
dotfiles_tmp_dir=$(mktemp -d)
git clone --no-checkout --separate-git-dir=$HOME/.dotfiles git@github.com:hoel-bagard/.dotfiles.git $dotfiles_tmp_dir

# Move all the files.
mv $dotfiles_tmp_dir/.git ~/.git
git -C ~ reset --hard

# Optional, do not show untracked files (notably those in the .config folder)
git -C ~ config status.showUntrackedFiles no
```

## Installing dependencies

### Arch

See [these instructions](https://github.com/hoel-bagard/arch-cheatsheet/blob/master/4-shell.md) to install the necessary packages on Arch Linux.

### Tmux

Install tpm:

```console
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

Then press `prefix + I` (capital i, as in Install) while in tmux to fetch the plugins. `prefix` is set to `C-space`.
