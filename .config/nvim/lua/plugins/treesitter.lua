-- Treesitter
-- Plugin specification for nvim-treesitter (its `main` branch: parsers and queries; highlighting and incremental selection are built into Neovim).
-- Language-specific parsers are added via opts merging from lua/plugins/languages/*.lua

---@class plugins.treesitter.opts
---@field ensure_installed? string[]

---@type LazyPluginSpec
return {
    "nvim-treesitter/nvim-treesitter",
    -- The main branch doesn't support lazy-loading.
    lazy = false,
    build = ":TSUpdate",
    -- Concatenate the languages' lists, instead of the last one replacing the others.
    opts_extend = { "ensure_installed" },
    ---@type plugins.treesitter.opts
    opts = {
        ensure_installed = { "vim", "vimdoc" },
    },

    ---@param opts plugins.treesitter.opts
    config = function(_, opts)
        -- Installs the missing parsers in the background (already installed ones are skipped).
        require("nvim-treesitter").install(opts.ensure_installed)

        vim.api.nvim_create_autocmd("FileType", {
            callback = function()
                -- Enable treesitter highlighting and disable regex syntax, when the filetype has a parser
                if pcall(vim.treesitter.start) then
                    -- Enable treesitter-based indentation
                    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                end
            end,
        })

        -- Incremental selection, with Neovim's built-in node selection (its `an` and `in` mappings are taken by mini.ai)
        ---@param direction "parent"|"child"
        local function select(direction)
            return function()
                if vim.fn.mode() == "n" then
                    vim.cmd.normal({ "v", bang = true })
                end
                vim.treesitter.select(direction, vim.v.count1)
            end
        end
        vim.keymap.set({ "n", "x" }, "<M-w>", select("parent"), { desc = "Select the parent treesitter node" })
        vim.keymap.set("x", "<M-C-w>", select("child"), { desc = "Select the child treesitter node" })
    end,
}
