# Tools for neovim: language servers, formatters and linters from nixpkgs, plus what lazy.nvim's build steps need at runtime.
# On NixOS the dotfiles disable Mason (its binaries don't run there); elsewhere it still runs alongside, for now.
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    # Build tools: nvim-treesitter compiles its parsers (with the tree-sitter CLI), telescope-fzf-native and LuaSnip run `make`.
    gcc
    gnumake
    tree-sitter
    # Nix
    nil
    nixd
    nixfmt
    # Shell
    bash-language-server
    shellcheck
    shfmt
    # YAML, TOML, JSON
    taplo
    vscode-json-languageserver
    yaml-language-server
    yamlfmt
    # Markdown and JSON formatting
    prettier
    # Spelling
    typos-lsp
  ];
}
