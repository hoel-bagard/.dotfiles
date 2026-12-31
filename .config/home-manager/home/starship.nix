# starship: the prompt, for zsh, bash and nushell. Its config is in the dotfiles (.config/starship/starship.toml), and each shell's config runs its init.
{ pkgs, ... }:
{
  home.packages = [ pkgs.starship ];
}
