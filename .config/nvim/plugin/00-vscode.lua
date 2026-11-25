-- Dependency for indent-blankline.
-- vim.pack.add({ "https://github.com/Mofiqul/vscode.nvim" })

-- Load the local working copy directly (not a vim.pack clone), so edits and branch switches in the repo
-- show up after restarting Neovim. Colors are in ~/git/personal/vscode.nvim/lua/vscode/colors.lua .
local vscode_path = vim.env.HOME .. "/git/personal/vscode.nvim"
vim.opt.runtimepath:prepend(vscode_path)
vim.opt.runtimepath:append(vscode_path .. "/after") -- treesitter query overrides

local vscode = require("vscode")

vscode.setup({
    italic_comments = true,
    underline_links = true,
})

vscode.load() -- why?
