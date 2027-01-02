-- Treesitter
-- nvim-treesitter (its `main` branch) provides the parsers and queries; highlighting and incremental selection are built into Neovim.
-- The plugin, prebuilt parsers and their queries come from Home Manager (home-manager/home/neovim.nix), which also lists the languages.

local dir = vim.fn.stdpath("data") .. "/nix/nvim-treesitter"

---@type LazyPluginSpec
return {
    "nvim-treesitter/nvim-treesitter",
    dir = dir,
    -- The main branch doesn't support lazy-loading.
    lazy = false,

    config = function()
        -- Before ~/.local/share/nvim/site, where parsers used to be compiled: Neovim uses the first parser and query it finds on the runtimepath.
        -- Removed first, since lazy.nvim already added it, and prepending an entry that is already there doesn't move it.
        vim.opt.rtp:remove(dir)
        vim.opt.rtp:prepend(dir)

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
