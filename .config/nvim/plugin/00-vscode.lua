-- Dependency for indent-blankline.
-- vim.pack.add({ "https://github.com/MartenBE/vscode.nvim-modern" })
vim.pack.add({ "https://github.com/Mofiqul/vscode.nvim" })

local vscode = require("vscode")

vscode.setup({
    italic_comments = true,
    italic_inlayhints = true,
    underline_links = true,
})

vscode.load() -- why?
