{
  config,
  lib,
  pkgs,
  ...
}:
let
  git = lib.getExe pkgs.git;
  home = lib.escapeShellArg config.home.homeDirectory;
in
{
  imports = [
    ./neovim.nix
    ./packages.nix
    ./tmux.nix
    ./zsh.nix
  ];

  # Like `system.stateVersion`: the Home Manager release this home was first set up with. Don't bump it on upgrades.
  home.stateVersion = "26.11";

  # Check out the dotfiles into $HOME (runs once, when ~/.git is missing).
  home.activation.dotfiles = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    if [ ! -e ${home}/.git ]; then
      tmp=$(mktemp -d)
      if run ${git} clone --quiet --no-checkout --separate-git-dir=${home}/.dotfiles https://github.com/hoel-bagard/.dotfiles.git "$tmp/dotfiles"; then
        run mv "$tmp/dotfiles/.git" ${home}/.git
        run ${git} -C ${home} reset --hard --quiet
      else
        warnEcho "Could not clone the dotfiles, will retry on the next activation."
      fi
      rm -rf "$tmp"
    fi
  '';
}
