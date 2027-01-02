-- Docker language configuration

---@type LazyPluginSpec[]
return {
    {
        "mfussenegger/nvim-lint",
        ---@type plugins.lint.opts
        opts = {
            linters_by_ft = {
                dockerfile = { "hadolint" },
            },
        },
    },
}
