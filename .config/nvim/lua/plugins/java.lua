---@type LazyPluginSpec
return {
    "nvim-java/nvim-java",
    -- It installs its JDK and tools through Mason, which doesn't work on NixOS.
    cond = not vim.g.nixos,

    opts = {

        -- load java test plugins
        java_test = {
            enable = false,
        },

        -- load java debugger plugins
        java_debug_adapter = {
            enable = false,
        },

        spring_boot_tools = {
            enable = false,
        },

        jdk = {
            -- install jdk using mason.nvim
            auto_install = true,
        },
    },
}
