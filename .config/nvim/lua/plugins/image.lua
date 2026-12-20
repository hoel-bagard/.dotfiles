---@type LazyPluginSpec
return {
    "3rd/image.nvim",
    -- Its magick rock is built by hererocks/luarocks, which doesn't work on NixOS (no python3, ImageMagick not in a standard path).
    cond = not vim.g.nixos,
    opts = {
        integrations = {
            markdown = {
                enabled = false,
                only_render_image_at_cursor = true,
            },
        },
    },
}
