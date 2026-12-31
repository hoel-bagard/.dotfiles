# Standalone Home Manager configurations, one per profile for machines that aren't NixOS: `home-switch <profile>` builds one and activates it.
# The homelab (NixOS) uses Home Manager's NixOS module instead: nix-config imports ./home and ./profiles/homelab.nix from this repo.
let
  pins = import ./.tack;
  # Explicit `config`/`overlays` so nothing from ~/.config/nixpkgs leaks in.
  pkgs = import pins.nixpkgs {
    config = { };
    overlays = [ ];
  };

  # Home Manager's entry point without flakes: evaluates the modules into a configuration, whose `activationPackage` is what gets activated.
  mkHome =
    profile:
    import "${pins.home-manager}/modules" {
      inherit pkgs;
      configuration = {
        imports = [
          ./home
          profile
        ];
        # Every configuration here is for a machine that isn't NixOS (the homelab gets its username and home directory from nix-config).
        home.username = "hoel";
        home.homeDirectory = "/home/hoel";
        # Integration with a non-NixOS distribution: XDG data dirs (desktop entries, icons), locales and terminfo from nixpkgs.
        targets.genericLinux.enable = true;
        # No graphical programs come from Nix, so no need for its GPU driver setup.
        targets.genericLinux.gpu.enable = false;
      };
    };
in
{
  # The desktop, the laptops and the work servers.
  full = mkHome ./profiles/full.nix;
  # The work laptop (WSL).
  light = mkHome ./profiles/light.nix;
}
