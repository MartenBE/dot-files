return {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    opts = {
        ensure_installed = "all",
        auto_install = false,

        highlight = {
            enable = true
        },
        indent = {
            enable = true
        },
    },
}