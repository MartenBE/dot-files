-- Dependency for indent-blankline.
vim.pack.add({ "https://github.com/MartenBE/vscode.nvim-modern" })

local vscode = require("vscode")

vscode.setup({
    italic_comments = true,
    underline_links = true,
})

vscode.load() -- why?
