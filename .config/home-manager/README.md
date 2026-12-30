# Home Manager

Packages and plugins for the dotfiles, from nixpkgs. The config files themselves stay plain files in this repo.

```text
default.nix     # The configurations for non-NixOS machines, one per profile, and their shared settings
home/           # Shared modules, one per tool
profiles/       # What differs between profiles
.tack/          # Pinned inputs (nixpkgs, home-manager), managed with tack
```

| Profile   | Machines                                     | Specifics                 |
| --------- | -------------------------------------------- | ------------------------- |
| `full`    | Desktop and laptops (Arch), work servers     |                           |
| `light`   | Work laptop (Arch in WSL, little disk space) | Weekly garbage collection |
| `homelab` | The homelab (NixOS)                          | Used by nix-config        |

The homelab doesn't use `default.nix`: nix-config imports `home/` and `profiles/homelab.nix` through Home Manager's NixOS module, and deploys them with the rest of the system.

## Setup on a new machine

Install Nix, clone the dotfiles into `~` as usual, then:

```sh
home-switch full     # or light: builds and activates, and remembers the profile for next time
```

## Usage

```sh
home-switch                       # apply changes (with the remembered profile)
nix run nixpkgs#tack -- update    # update the pinned inputs (from this folder), then home-switch
```
