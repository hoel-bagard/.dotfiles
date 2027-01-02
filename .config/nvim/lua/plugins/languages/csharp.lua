-- C# language configuration
-- LSP: omnisharp

---@type LazyPluginSpec[]
return {
    {
        "neovim/nvim-lspconfig",
        opts = function()
            local capabilities = _G.LspCapabilities and _G.LspCapabilities() or {}
            vim.lsp.config("omnisharp", {
                capabilities = capabilities,
            })
            vim.lsp.enable("omnisharp")
        end,
    },
}
