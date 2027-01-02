---@type LazyPluginSpec
return {
    "3rd/image.nvim",
    opts = {
        -- The default: converts images with ImageMagick's `magick` command (installed by Home Manager), not the magick Lua rock.
        processor = "magick_cli",
        integrations = {
            markdown = {
                enabled = false,
                only_render_image_at_cursor = true,
            },
        },
    },
}
