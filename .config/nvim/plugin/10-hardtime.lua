vim.pack.add({ "https://github.com/m4xshen/hardtime.nvim" })

require("hardtime").setup({
    disable_mouse = false,
    restriction_mode = "hint",
})
