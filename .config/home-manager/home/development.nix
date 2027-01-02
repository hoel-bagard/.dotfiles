{ pkgs, ... }:
{
  home.packages = with pkgs; [
    uv
    rustup
  ];
}
