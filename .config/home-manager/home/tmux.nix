# tmux: the config comes from the dotfiles (tmux.conf), the plugins from nixpkgs.
{ pkgs, ... }:
{
  home.packages = [ pkgs.tmux ];

  # Sourced at the end of tmux.conf. `rtp` is each plugin's entry script.
  xdg.dataFile."tmux/nix-plugins.conf".text = with pkgs.tmuxPlugins; ''
    run-shell ${sensible.rtp}
    run-shell ${vim-tmux-navigator.rtp}
    run-shell ${yank.rtp}
    run-shell ${dracula.rtp}
  '';
}
