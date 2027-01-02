vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.g.have_nerd_font = true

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
}, {
    -- Don't build plugins' Lua rocks: image.nvim lists the magick rock, but uses the `magick` command (see lua/plugins/image.lua).
    rocks = { enabled = false },
})
require("settings")
require("keymaps")
require("python-f-strings").setup()
