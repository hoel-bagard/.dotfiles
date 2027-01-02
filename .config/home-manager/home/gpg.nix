# GnuPG, and its agent: Home Manager writes ~/.gnupg/gpg-agent.conf and the agent's systemd user sockets (replacing the distribution's).
{ pkgs, ... }:
{
  home.packages = [ pkgs.gnupg ];

  services.gpg-agent = {
    enable = true;
    # Remember the passphrase for a day (in seconds).
    defaultCacheTtl = 86400;
    maxCacheTtl = 86400;
    # Passphrase prompt in the terminal (GPG_TTY is set by the zsh config).
    pinentry.package = pkgs.pinentry-curses;
  };
}
