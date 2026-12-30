# Settings for every machine that isn't NixOS (all the profiles in default.nix).
{
  home.username = "hoel";
  home.homeDirectory = "/home/hoel";

  # Integration with a non-NixOS distribution: XDG data dirs (desktop entries, icons), locales and terminfo from nixpkgs.
  targets.genericLinux.enable = true;
}
