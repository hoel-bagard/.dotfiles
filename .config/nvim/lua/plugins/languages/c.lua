-- C/C++ language configuration

---@type LazyPluginSpec[]
return {
    {
        "neovim/nvim-lspconfig",
        opts = function()
            local capabilities = _G.LspCapabilities and _G.LspCapabilities() or {}
            vim.lsp.config("clangd", { capabilities = capabilities })
            vim.lsp.enable("clangd")
        end,
    },
}
