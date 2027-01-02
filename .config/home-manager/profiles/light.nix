# The work laptop: Arch in WSL, with little disk space. Rust and Python, but not the other languages' neovim tools.
{
  imports = [ ../home/development.nix ];

  # Weekly, delete generations older than 2 weeks and the store paths only they used (a systemd user timer: needs `systemd=true` in WSL's /etc/wsl.conf).
  nix.gc = {
    automatic = true;
    options = "--delete-older-than 14d";
  };
}
