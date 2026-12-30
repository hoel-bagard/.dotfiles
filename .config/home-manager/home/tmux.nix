# tmux: the config comes from the dotfiles, the plugins from nixpkgs (replacing tpm).
{ pkgs, ... }:
{
  home.packages = [ pkgs.tmux ];

  # tmux.conf sources this instead of starting tpm when it exists: the same plugins, in the same order. `rtp` is each plugin's entry script.
  xdg.dataFile."tmux/nix-plugins.conf".text = with pkgs.tmuxPlugins; ''
    run-shell ${sensible.rtp}
    run-shell ${vim-tmux-navigator.rtp}
    run-shell ${yank.rtp}
    run-shell ${dracula.rtp}
  '';
}
