# Tools for neovim: language servers, formatters and linters, plus what lazy.nvim's build steps need at runtime.
# The languages every profile needs; the others are in neovim-extras.nix.
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    # Build tools: nvim-treesitter compiles its parsers (with the tree-sitter CLI), telescope-fzf-native and LuaSnip run `make`.
    gcc
    gnumake
    tree-sitter
    # Shell
    bash-language-server
    shellcheck
    shfmt
    # Nix
    nil
    nixd
    nixfmt
    # Lua (the nvim config itself)
    lua-language-server
    stylua
    # YAML, TOML, JSON
    taplo
    vscode-json-languageserver
    yaml-language-server
    yamlfmt
    # Markdown, JSON formatting
    prettier
    # Docker
    hadolint
    # GitHub Actions
    actions-languageserver
    actionlint
    # just
    just
    just-lsp
    # Spelling
    typos-lsp
  ];
}
