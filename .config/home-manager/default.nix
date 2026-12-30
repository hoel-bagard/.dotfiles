# Standalone Home Manager configurations, one per machine that isn't NixOS: `home-switch <name>` builds one and activates it.
# NixOS hosts (mandos) use Home Manager's NixOS module instead: their system config imports ./home and ./machines/<host>.nix from this repo.
let
  pins = import ./.tack;
  # Explicit `config`/`overlays` so nothing from ~/.config/nixpkgs leaks in.
  pkgs = import pins.nixpkgs {
    config = { };
    overlays = [ ];
  };

  # Home Manager's entry point without flakes: evaluates the modules into a configuration, whose `activationPackage` is what gets activated.
  mkHome =
    machine:
    import "${pins.home-manager}/modules" {
      inherit pkgs;
      # Extra arguments for every module, next to `config`, `pkgs`, `lib`...
      extraSpecialArgs = { inherit pins; };
      configuration.imports = [
        ./home
        machine
      ];
    };
in
{
  desktop = mkHome ./machines/desktop.nix;
}
