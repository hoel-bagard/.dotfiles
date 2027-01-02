# Tools for neovim for the other languages, on top of neovim.nix.
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    # C, C++
    clang-tools
    # C#
    omnisharp-roslyn
    # Java
    jdt-language-server
    google-java-format
    # TypeScript, JavaScript
    typescript-language-server
    # CSS, Tailwind
    tailwindcss-language-server
    rustywind
    # GraphQL
    graphql-language-service-cli
    # nushell (its language server is `nu --lsp`)
    nushell
    # Dioxus (Rust): `dx fmt`
    dioxus-cli
  ];
}
