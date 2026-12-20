vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.g.have_nerd_font = true

-- On NixOS, language servers and tools come from Nix, this flag is used to disable Mason and a few other things.
vim.g.nixos = vim.uv.fs_stat("/etc/NIXOS") ~= nil

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable", -- latest stable release
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    { import = "plugins" },
    { import = "plugins.languages" },
})
require("settings")
require("keymaps")
require("python-f-strings").setup()
