vim.pack.add({ "https://github.com/kylechui/nvim-surround" })

require("nvim-surround").setup({
})

vim.keymap.set("n", "sa", "<Plug>(nvim-surround-normal)", {
    desc = "Add a surrounding pair around a motion (normal mode)",
})
vim.keymap.set("n", "sd", "<Plug>(nvim-surround-delete)", {
    desc = "Delete a surrounding pair",
})
vim.keymap.set("n", "sr", "<Plug>(nvim-surround-change)", {
    desc = "Change a surrounding pair",
})
