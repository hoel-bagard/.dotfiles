---@type LazyPluginSpec
return {
    "nvim-neo-tree/neo-tree.nvim",
    -- branch = "v3.x",
    branch = "main",
    opts = {
        window = {
            mappings = {
                ["P"] = {
                    "toggle_preview",
                    config = {
                        use_float = false,
                        -- Images in the preview window, with snacks.nvim's image module.
                        use_snacks_image = true,
                        -- title = 'Neo-tree Preview',
                    },
                },
            },
        },
    },
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-tree/nvim-web-devicons", -- not strictly required, but recommended
        "MunifTanjim/nui.nvim",
    },
    cmd = "Neotree",
}
