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
      configuration.imports = [
        ./home
        ./standalone.nix
        profile
      ];
    };
in
{
  # The desktop, the laptops and the work servers.
  full = mkHome ./profiles/full.nix;
  # The work laptop (WSL).
  light = mkHome ./profiles/light.nix;
}
