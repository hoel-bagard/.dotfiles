{
  imports = [
    ./gpg.nix
    ./neovim.nix
    ./packages.nix
    ./tmux.nix
    ./zsh.nix
  ];

  # Like `system.stateVersion`: the Home Manager release this home was first set up with. Don't bump it on upgrades.
  home.stateVersion = "26.11";
}
