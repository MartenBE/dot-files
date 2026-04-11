-- Make sure to set $XDG_CONFIG_HOME to ~/.config
--
-- https://neovim.io/doc/user/lua-guide.html#lua-guide
--
-- Good defaults:
--     - https://github.com/nvim-lua/kickstart.nvim
--     - https://github.com/NvChad/NvChad
--     - https://github.com/LazyVim/LazyVim

-- These must be declared first so plugins know this (e.g. conform.nvim)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Built-in

vim.cmd.packadd("nvim.difftool")
require("difftool")

vim.cmd.packadd("nvim.undotree")
require("undotree")

require("lua.ui2") -- Experimental

-- Custom

require("symbols") -- First so other lua code can use them.
require("functions") -- First so other lua code can use them.
require("options")
require("diagnostics")
require("autocomplete")
require("keymaps")
require("filetypes")
require("autocommands")
