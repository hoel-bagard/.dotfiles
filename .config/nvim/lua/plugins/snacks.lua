---@type LazyPluginSpec
return {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    ---@type snacks.Config
    opts = {
        bigfile = { enabled = true },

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

    config = function(_, opts)
        require("snacks").setup(opts)

        -- Without kitty's unicode placeholders (e.g. in WezTerm), images are drawn at a screen position, above everything else.
        -- snacks.nvim doesn't remove them when their window gets hidden (covered by a float, or showing another buffer), so remove them here.
        local Placement = require("snacks.image.placement")
        local update = Placement.update
        function Placement:update()
            if not Snacks.image.terminal.env().placeholders and self:valid() and #self:state().wins == 0 then
                if self._state then
                    Snacks.image.terminal.request({ a = "d", d = "i", i = self.img.id, p = self.id })
                    -- Forget what was drawn, so the image is drawn again when its window shows up.
                    self._state = nil
                end
                return
            end
            update(self)
        end
    end,

    -- stylua: ignore
    keys = {
        -- Top Pickers & Explorer
        { "<leader>ch", function() snacks.picker.command_history() end, desc = "[C]ommand [H]istory" },
        { "<leader>mn", function() snacks.picker.notifications() end, desc = "Notification History" },
    },
}
