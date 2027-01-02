-- Markdown language configuration

---@type LazyPluginSpec[]
return {
    {
        "stevearc/conform.nvim",
        ---@type conform.setupOpts
        opts = {
            formatters_by_ft = {
                markdown = { "prettier" },
            },
        },
    },
}
