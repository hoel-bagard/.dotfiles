# zsh: the config files come from the dotfiles (.zshrc, .config/zsh), the plugins and tools from nixpkgs.
{ pkgs, ... }:
let
  omz = "${pkgs.oh-my-zsh}/share/oh-my-zsh";
  # nixpkgs-unstable, for the packages that need a newer version than the stable release has. Imported here, from this repo's pins, so the module works wherever it's used.
  unstable = import (import ../.tack).nixpkgs-unstable {
    inherit (pkgs.stdenv.hostPlatform) system;
    config = { };
    overlays = [ ];
  };
in
{
  # Sourced by .zshrc before oh-my-zsh: the prompt, the completion definitions, and oh-my-zsh's plugins.
  # oh-my-zsh then runs compinit, which picks up every completion on `fpath`.
  xdg.dataFile."zsh/nix-plugins.zsh".text = ''
    source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme
    fpath+=(${pkgs.zsh-completions}/share/zsh/site-functions)

    # oh-my-zsh, loaded afterwards by oh-my-zsh.zsh, from $ZSH.
    export ZSH=${omz}
    # $ZSH is read-only (in /nix/store), so caches and generated completions go to ~/.cache.
    export ZSH_CACHE_DIR="''${XDG_CACHE_HOME:-$HOME/.cache}/oh-my-zsh"
    mkdir -p "$ZSH_CACHE_DIR/completions"
    # Updates come with nixpkgs.
    zstyle ':omz:update' mode disabled

    # Loaded by oh-my-zsh itself (after its compinit: the plugins register completions with compdef, which compinit defines).
    plugins+=(git sudo rsync colorize docker)
    if [ -f /etc/arch-release ]; then
      plugins+=(archlinux command-not-found)
    fi
  '';

  # Sourced at the end of .zshrc, in this order: fzf-tab needs compinit to have run, and must come before the plugins that wrap widgets. zsh-syntax-highlighting must be the last plugin.
  xdg.dataFile."zsh/nix-plugins-after.zsh".text = ''
    source ${pkgs.zsh-fzf-tab}/share/fzf-tab/fzf-tab.plugin.zsh
    source ${pkgs.zsh-autosuggestions}/share/zsh-autosuggestions/zsh-autosuggestions.zsh
    source ${pkgs.zsh-syntax-highlighting}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
  '';

  home.packages = with pkgs; [
    # Used by the zsh config itself.
    fastfetch
    fzf
    gettext # provides envsubst, which env.zsh uses to expand the variables in ~/.env
    # From unstable: 0.11 changed the database format (db.zo to db.txt), and 0.10 (stable) can't read the new one.
    unstable.zoxide
  ];

  # Install dirvenv, the shell hook that runs direnv is in .config/zsh/tools/direnv.zsh.
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true; # caches `use nix` environments.
  };
}
