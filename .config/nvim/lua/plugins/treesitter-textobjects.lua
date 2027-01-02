---@type LazyPluginSpec
return {
    "nvim-treesitter/nvim-treesitter-textobjects",
    branch = "main",
    init = function()
        -- Disable entire built-in ftplugin mappings to avoid conflicts.
        -- See https://github.com/neovim/neovim/tree/master/runtime/ftplugin for built-in ftplugins.
        vim.g.no_plugin_maps = true
    end,
    opts = {
        select = {
            -- Automatically jump forward to textobj, similar to targets.vim
            lookahead = true,
        },
    },
    config = function(_, opts)
        require("nvim-treesitter-textobjects").setup(opts)

        -- The captures are defined in each language's textobjects.scm (locals.scm for @local.scope)
        local textobjects = {
            { "af", "@function.outer", "textobjects", "Select [a]round [f]unction" },
            { "if", "@function.inner", "textobjects", "Select [i]nner [f]unction" },
            { "ac", "@class.outer", "textobjects", "Select [a]round [c]lass" },
            { "ic", "@class.inner", "textobjects", "Select [i]nner [c]lass" },
            { "as", "@local.scope", "locals", "Select [a]round language [s]cope" },
        }
        for _, textobject in ipairs(textobjects) do
            local keys, query, group, desc = unpack(textobject)
            vim.keymap.set({ "x", "o" }, keys, function()
                require("nvim-treesitter-textobjects.select").select_textobject(query, group)
            end, { desc = desc })
        end
    end,
}
