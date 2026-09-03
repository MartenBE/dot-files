-- Dependency for indent-blankline.
-- Can be found at ~/.local/share/nvim/site/pack/core/opt/vscode.nvim/lua/vscode/ .
vim.pack.add({ "https://github.com/Mofiqul/vscode.nvim" })

local vscode = require("vscode")

vscode.setup({
    italic_comments = true,
    underline_links = true,
})

vscode.load() -- why?
