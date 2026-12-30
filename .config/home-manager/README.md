# Home Manager

Packages and plugins for the dotfiles (the config files themselves stay plain files in this repo).

```text
default.nix     # One configuration per profile, for non-NixOS machines (e.g. `full`)
home/           # Shared modules, one per tool (CLI packages, ...)
standalone.nix  # Settings for every non-NixOS machine (username, non-NixOS integration)
profiles/       # Per-profile settings: full, light (work laptop, with garbage collection), homelab
.tack/          # Pinned inputs (nixpkgs, home-manager), managed with tack
```

The homelab (NixOS) doesn't use `default.nix`: nix-config imports `home/` and `profiles/homelab.nix` through Home Manager's NixOS module.

## Usage

```sh
home-switch [profile]                      # build and activate (the profile is remembered after the first time)
nix run nixpkgs#tack -- update             # update the pinned inputs (from this folder)
```
