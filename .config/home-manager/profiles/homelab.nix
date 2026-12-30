# NixOS homelab server config. The Home Manager's NixOS module in nix-config uses it.

# How this file is used:
# The homelab's setup is updated by deploying its config through ssh.
# When evaluating the config (on the desktop), Nix reads this file and includes the small script below into the system that gets deployed to the homelab.
# The homelab then runs the script on each deploy/boot, which clones the dotfiles if they aren't there yet.
#
# Note:
# The version of this file that is used is the one pinned by nix-config (a commit of this repo, downloaded from GitHub), not a local checkout.
# Editing this file has no effect until it's pushed, the pin is updated in nix-config, and the homelab is redeployed.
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
