# General-purpose CLI tools.
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    # Prompt, for zsh, bash and nushell (config: .config/starship/starship.toml).
    starship
    # Files and search.
    bat
    eza
    fd
    ripgrep
    # Disk usage and file transfers.
    dust
    rsync
    sshfs
    unzip
    # System monitoring.
    btop
    htop
    # Git.
    delta
    gnupg
    # Data and scripting.
    jq
    python3Packages.ipython
  ];
}
