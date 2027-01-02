---@type LazyPluginSpec
return {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    ---@type snacks.Config
    opts = {
        bigfile = { enabled = true },

        -- Image viewer (kitty graphics protocol), converting images with ImageMagick's `magick` (installed by Home Manager).
        -- Not inside documents (markdown, html...), only image files.
        image = {
            enabled = true,
            doc = { enabled = false },
        },

        dashboard = {
            sections = {
                { section = "header" },
                {
                    pane = 2,
                    section = "terminal",
                    cmd = "colorscript -e square",
                    height = 5,
                    padding = 1,
                },
                { section = "keys", gap = 1, padding = 1 },
                { pane = 2, icon = " ", title = "Recent Files", section = "recent_files", indent = 2, padding = 1 },
                { pane = 2, icon = " ", title = "Projects", section = "projects", indent = 2, padding = 1 },
                {
                    pane = 2,
                    icon = " ",
                    title = "Git Status",
                    section = "terminal",
                    enabled = function()
                        return Snacks.git.get_root() ~= nil
                    end,
                    cmd = "git status --short --branch --renames",
                    height = 5,
                    padding = 1,
                    ttl = 5 * 60,
                    indent = 3,
                },
                { section = "startup" },
            },
        },

        picker = { enabled = true },
        input = { enabled = true },
        notifier = { enabled = true },
        indent = { enabled = true, animate = { enabled = false } },
        quickfile = { enabled = true },
        git = { enabled = true },
        gitbrowse = { enabled = true },
    },

    -- stylua: ignore
    keys = {
        -- Top Pickers & Explorer
        { "<leader>ch", function() snacks.picker.command_history() end, desc = "[C]ommand [H]istory" },
        { "<leader>mn", function() snacks.picker.notifications() end, desc = "Notification History" },
    },
}
