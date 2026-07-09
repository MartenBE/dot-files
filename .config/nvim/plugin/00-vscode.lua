-- Dependency for indent-blankline.
vim.pack.add({ "https://github.com/Mofiqul/vscode.nvim" })

local vscode = require("vscode")

vscode.setup({
    italic_comments = true,
    underline_links = true,
})

vscode.load() -- why?
