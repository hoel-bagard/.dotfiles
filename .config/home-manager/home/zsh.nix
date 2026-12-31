# zsh: the config files come from the dotfiles (.zshrc, .config/zsh), the plugins and tools from nixpkgs.
{ pkgs, ... }:
let
  omz = "${pkgs.oh-my-zsh}/share/oh-my-zsh";
in
{
  # Sourced by .zshrc: the plugins, in order.
  xdg.dataFile."zsh/nix-plugins.zsh".text = ''
    source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme
    source ${pkgs.zsh-syntax-highlighting}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
    fpath+=(${pkgs.zsh-completions}/share/zsh/site-functions)
    source ${pkgs.zsh-autosuggestions}/share/zsh-autosuggestions/zsh-autosuggestions.zsh
    source ${pkgs.zsh-fzf-tab}/share/fzf-tab/fzf-tab.plugin.zsh

    # oh-my-zsh plugins. oh-my-zsh itself is loaded afterwards by oh-my-zsh.zsh, from $ZSH.
    export ZSH=${omz}
    # $ZSH is read-only (in /nix/store), so caches and generated completions go to ~/.cache.
    export ZSH_CACHE_DIR="''${XDG_CACHE_HOME:-$HOME/.cache}/oh-my-zsh"
    mkdir -p "$ZSH_CACHE_DIR/completions"
    # Updates come with nixpkgs.
    zstyle ':omz:update' mode disabled
    for plugin in git sudo rsync colorize docker; do
      source ${omz}/plugins/$plugin/$plugin.plugin.zsh
    done
    # Arch only: pacman aliases, and package suggestions for unknown commands (with pkgfile, from pacman).
    if [ -f /etc/arch-release ]; then
      for plugin in archlinux command-not-found; do
        source ${omz}/plugins/$plugin/$plugin.plugin.zsh
      done
    fi
  '';

  home.packages = with pkgs; [
    # Used by the zsh config itself.
    fastfetch
    fzf
    gettext # envsubst, for ~/.env
    zoxide
  ];

  # The hook is in the dotfiles (tools/direnv.zsh). nix-direnv caches `use nix` environments.
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };
}
