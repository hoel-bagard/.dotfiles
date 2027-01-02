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

    --- This whole function is AI code to make the images part more usable on WezTerm.
    --- Remove it if changing terminal or if snacks provides better support.
    config = function(_, opts)
        require("snacks").setup(opts)

        -- Without kitty's unicode placeholders (e.g. in WezTerm), images are drawn at a screen position, above everything else.
        -- snacks.nvim doesn't remove them when their window gets hidden (another buffer in it, or covered by a float, like a picker, the cmdline or which-key), so remove them here.
        local Placement = require("snacks.image.placement")
        local update = Placement.update

        -- Whether a float is on top of the window (anywhere, to keep it simple).
        ---@param win integer
        local function covered_by_float(win)
            local zindex = vim.api.nvim_win_get_config(win).zindex or 0
            return vim.iter(vim.api.nvim_tabpage_list_wins(0)):any(function(other)
                local config = vim.api.nvim_win_get_config(other)
                return config.relative ~= "" and not config.hide and (config.zindex or 50) > zindex
            end)
        end

        function Placement:update()
            if not Snacks.image.terminal.env().placeholders and self:valid() then
                local wins = self:state().wins
                if #wins == 0 or vim.iter(wins):any(covered_by_float) then
                    if self._state then
                        Snacks.image.terminal.request({ a = "d", d = "i", i = self.img.id, p = self.id })
                        -- Forget what was drawn, so the image is drawn again when its window is visible again.
                        self._state = nil
                    end
                    return
                end
            end
            update(self)
        end

        -- Floats opened with `noautocmd` (which-key, noice) trigger no event, so also check after each redraw.
        local placements = setmetatable({}, { __mode = "k" })
        local new = Placement.new
        function Placement.new(...)
            local placement = new(...)
            placements[placement] = true
            return placement
        end
        vim.api.nvim_set_decoration_provider(vim.api.nvim_create_namespace("snacks.image.floats"), {
            on_start = function()
                if next(placements) then
                    vim.schedule(function()
                        for placement in pairs(placements) do
                            if placement.closed then
                                placements[placement] = nil
                            else
                                placement:update()
                            end
                        end
                    end)
                end
            end,
        })
    end,

    -- stylua: ignore
    keys = {
        -- Top Pickers & Explorer
        { "<leader>ch", function() snacks.picker.command_history() end, desc = "[C]ommand [H]istory" },
        { "<leader>mn", function() snacks.picker.notifications() end, desc = "Notification History" },
    },
}
