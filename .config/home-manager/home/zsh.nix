# zsh: the config files come from the dotfiles (checked out in ~), the plugins and tools from nixpkgs (replacing zinit).
{ pkgs, ... }:
let
  omz = "${pkgs.oh-my-zsh}/share/oh-my-zsh";
in
{
  # .zshrc sources this instead of zinit.zsh when it exists: the same plugins, in the same order.
  xdg.dataFile."zsh/nix-plugins.zsh".text = ''
    source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme
    source ${pkgs.zsh-syntax-highlighting}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
    fpath+=(${pkgs.zsh-completions}/share/zsh/site-functions)
    source ${pkgs.zsh-autosuggestions}/share/zsh-autosuggestions/zsh-autosuggestions.zsh
    source ${pkgs.zsh-fzf-tab}/share/fzf-tab/fzf-tab.plugin.zsh

    # oh-my-zsh plugins (zinit's OMZP:: snippets). oh-my-zsh itself is loaded afterwards by oh-my-zsh.zsh, from $ZSH.
    export ZSH=${omz}
    # $ZSH is read-only (in /nix/store), so caches and generated completions go to ~/.cache.
    export ZSH_CACHE_DIR="''${XDG_CACHE_HOME:-$HOME/.cache}/oh-my-zsh"
    mkdir -p "$ZSH_CACHE_DIR/completions"
    # Updates come with nixpkgs.
    zstyle ':omz:update' mode disabled
    for plugin in git sudo rsync colorize docker; do
      source ${omz}/plugins/$plugin/$plugin.plugin.zsh
    done
  '';

  home.packages = with pkgs; [
    # Used by the zsh config itself.
    fastfetch
    fzf
    gettext # envsubst, for ~/.env
    zoxide
  ];

  # The hook is in the dotfiles (tools/direnv.zsh). The module adds nix-direnv, which caches `use nix` environments.
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };
}
