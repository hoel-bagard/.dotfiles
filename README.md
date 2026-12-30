# My dotfiles

## Install

This way of doing is taken from [this hacker news thread](https://news.ycombinator.com/item?id=11071754).

```zsh
dotfiles_tmp_dir=$(mktemp -d)
git clone --no-checkout --separate-git-dir=$HOME/.dotfiles git@github.com:hoel-bagard/.dotfiles.git $dotfiles_tmp_dir

# Move all the files.
mv $dotfiles_tmp_dir/.git ~/.git
git -C ~ reset --hard
```

## Installing dependencies

### Arch

See [these instructions](https://github.com/hoel-bagard/arch-cheatsheet/blob/master/4-shell.md) to install the necessary packages on Arch Linux.

### Tmux

tmux and its plugins come from Home Manager (see [.config/home-manager](.config/home-manager/README.md)). `prefix` is set to `C-space`.
