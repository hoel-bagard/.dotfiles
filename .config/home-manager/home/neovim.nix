# Tools for neovim: language servers, formatters and linters, treesitter parsers, plus what lazy.nvim's build steps need at runtime.
{
  config,
  lib,
  pkgs,
  ...
}:
let
  # nvim-treesitter with the grammars' parsers and queries, all from the same nixpkgs revision, so they match.
  nvim-treesitter = pkgs.vimPlugins.nvim-treesitter.withPlugins (
    grammars: map (name: grammars.${name}) config.dotfiles.neovim.treesitterGrammars
  );
in
{
  # An option of our own, so that other modules (neovim-extras.nix) can add their languages: lists set in several modules are concatenated.
  options.dotfiles.neovim.treesitterGrammars = lib.mkOption {
    type = lib.types.listOf lib.types.str;
    description = "Languages whose treesitter parser and queries neovim gets (names from nvim-treesitter).";
  };

  config.dotfiles.neovim.treesitterGrammars = [
    "bash"
    "dockerfile"
    "json"
    "just"
    "lua"
    "markdown"
    "markdown_inline"
    "nix"
    "python"
    "ron"
    "rust"
    "toml"
    "vim"
    "vimdoc"
    "yaml"
  ];

  # lazy.nvim loads nvim-treesitter from here (lua/plugins/treesitter.lua): the plugin itself, the parsers (prebuilt, nothing to compile) and their queries.
  config.xdg.dataFile."nvim/nix/nvim-treesitter".source = pkgs.symlinkJoin {
    name = "nvim-treesitter-with-grammars";
    paths = [ nvim-treesitter ] ++ nvim-treesitter.passthru.dependencies;
  };

  config.home.packages = with pkgs; [
    neovim
    # Build tools: telescope-fzf-native, LuaSnip and CopilotChat run `make`.
    gcc
    gnumake
    # Shell
    bash-language-server
    shellcheck
    shfmt
    # Nix
    nil
    nixd
    nixfmt
    # Lua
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
    # Images in nvim (through snacks.nvim)
    imagemagick
  ];
}
