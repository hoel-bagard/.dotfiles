# The Arch desktop.
{ pins, pkgs, ... }:
{
  home.username = "hoel";
  home.homeDirectory = "/home/hoel";

  # Integration with a non-NixOS distribution: XDG data dirs (desktop entries, icons), locales and terminfo from nixpkgs.
  targets.genericLinux.enable = true;

  home.packages = [
    # Runs graphical programs from nixpkgs with the host's GPU drivers (`nixGL <program>`), which they can't find on their own outside NixOS.
    (import pins.nixgl { inherit pkgs; }).auto.nixGLDefault
  ];
}
