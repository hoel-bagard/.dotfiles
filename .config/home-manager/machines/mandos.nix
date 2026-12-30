# The homelab server (NixOS, through Home Manager's NixOS module in nix-config, which sets the username and home directory).
# The modules come from nix-config's pinned copy of this repo; this step creates the editable checkout in ~ that zsh, nvim and tmux read.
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
  # Check out the dotfiles into $HOME (runs once, when ~/.git is missing, e.g. after a reinstall).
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
