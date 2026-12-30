# Home Manager

Packages and plugins for the dotfiles (the config files themselves stay plain files in this repo).

```text
default.nix     # One configuration per non-NixOS machine (e.g. `desktop`)
home/           # Shared modules: zsh and tmux plugins, neovim tools, CLI packages
machines/       # Per-machine settings (username, non-NixOS integration...)
.tack/          # Pinned inputs (nixpkgs, home-manager), managed with tack
```

NixOS hosts (`mandos`) don't use `default.nix`: their system config imports `home/` and `machines/<host>.nix` through Home Manager's NixOS module.

## Usage

```sh
home-switch [machine]                      # build and activate (default: desktop)
nix run nixpkgs#tack -- update             # update the pinned inputs (from this folder)
```
