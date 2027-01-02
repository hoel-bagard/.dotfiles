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
        -- snacks.nvim doesn't remove them when their window gets hidden (another buffer in it, or covered by a float, like a picker, the cmdline or which-key), so remove them here.
        local Placement = require("snacks.image.placement")
        local update = Placement.update

        -- Whether a float on top of the window overlaps the image drawn at its top-left corner.
        ---@param win integer
        ---@param loc snacks.image.Loc
        local function covered_by_float(win, loc)
            local zindex = vim.api.nvim_win_get_config(win).zindex or 0
            local row, col = unpack(vim.api.nvim_win_get_position(win))
            local bottom, right = row + loc.height, col + loc.width
            for _, other in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
                local config = vim.api.nvim_win_get_config(other)
                if config.relative ~= "" and not config.hide and (config.zindex or 50) > zindex then
                    local r, c = unpack(vim.api.nvim_win_get_position(other))
                    -- + 2: room for a border.
                    local b, rt = r + vim.api.nvim_win_get_height(other) + 2, c + vim.api.nvim_win_get_width(other) + 2
                    if r < bottom and row < b and c < right and col < rt then
                        return true
                    end
                end
            end
            return false
        end

        function Placement:update()
            if not Snacks.image.terminal.env().placeholders and self:valid() then
                local state = self:state()
                if
                    #state.wins == 0
                    or vim.iter(state.wins):any(function(win)
                        return covered_by_float(win, state.loc)
                    end)
                then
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
