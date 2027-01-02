# GnuPG, and its agent: Home Manager writes ~/.gnupg/gpg-agent.conf and the agent's systemd user sockets (replacing the distribution's).
{ pkgs, ... }:
{
  home.packages = [ pkgs.gnupg ];

  services.gpg-agent = {
    enable = true;
    # Make GnuPG remember the password for the whole session (86400 is one day in seconds).
    defaultCacheTtl = 86400;
    maxCacheTtl = 86400;
    # Passphrase prompt in the terminal.
    pinentry.package = pkgs.pinentry-curses;
  };
}
