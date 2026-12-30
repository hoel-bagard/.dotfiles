# The Arch desktop.
{
  home.username = "hoel";
  home.homeDirectory = "/home/hoel";

  # Integration with a non-NixOS distribution: XDG data dirs (desktop entries, icons), locales and terminfo from nixpkgs.
  targets.genericLinux.enable = true;
}
