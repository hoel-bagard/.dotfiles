# zsh: the config files come from the dotfiles (.zshrc, .config/zsh), the plugins and tools from nixpkgs.
{ pkgs, ... }:
let
  omz = "${pkgs.oh-my-zsh}/share/oh-my-zsh";
in
{
  # Sourced by .zshrc before oh-my-zsh: the prompt, the completion definitions, and oh-my-zsh's plugins.
  # oh-my-zsh then runs compinit, which picks up every completion on `fpath` (zsh-completions' included).
  xdg.dataFile."zsh/nix-plugins.zsh".text = ''
    source ${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme
    fpath+=(${pkgs.zsh-completions}/share/zsh/site-functions)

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
    if [ -f /etc/arch-release ]; then
      for plugin in archlinux command-not-found; do
        source ${omz}/plugins/$plugin/$plugin.plugin.zsh
      done
    fi
  '';

  # Sourced at the end of .zshrc, in this order (from each plugin's docs): fzf-tab needs compinit to have run, and must come before the plugins that wrap widgets; zsh-syntax-highlighting must be the last plugin.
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
    zoxide
  ];

  # Install dirvenv, the shell hook that runs direnv is in .config/zsh/tools/direnv.zsh.
  programs.direnv = {
    enable = true;
    nix-direnv.enable = true; # caches `use nix` environments.
  };
}
