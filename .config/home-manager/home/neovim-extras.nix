# Tools for neovim for the other languages, on top of neovim.nix.
{ pkgs, ... }:
{
  # Added to neovim.nix's list.
  dotfiles.neovim.treesitterGrammars = [
    "c"
    "c_sharp"
    "cpp"
    "css"
    "graphql"
    "html"
    "java"
    "javascript"
    "typescript"
  ];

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
    # nushell, for `nu --lsp`
    nushell
    # Dioxus, for `dx fmt`
    dioxus-cli
  ];
}
