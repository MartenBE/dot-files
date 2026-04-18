vim.pack.add({ "https://github.com/brenoprata10/nvim-highlight-colors" })

require("nvim-highlight-colors").setup({
    enable_ansi = true,
    enable_xterm256 = true,
    enable_xtermTrueColor = true,
    enable_ls_colors = true,
    enable_hsl_without_function = true,
    enable_tailwind = true,
})
