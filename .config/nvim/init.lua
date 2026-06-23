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

-- Custom

require("symbols") -- First so other lua code can use them.
require("functions") -- First so other lua code can use them.
require("options")
require("theme")
require("diagnostics")
require("autocomplete")
require("keymaps")
require("filetypes")
require("autocommands")

-- Built-in

vim.cmd.packadd("nvim.difftool")
vim.cmd.packadd("nvim.undotree")
require("ui2") -- Experimental

-- Clean up plugins
--
-- Execute :lua vim.pack.update(nil, { offline = true }) to see the state of all
-- plugins managed by vim.pack. The { offline = true } is optional to not
-- redownload new updates.
--
-- The shown confirmation buffer already shows all plugins, active (i.e. loaded)
-- or not. The not active plugins have a visible (not active) suffix in their
-- title.
--
-- You can delete a plugin via in-process LSP code action. With default
-- mappings, type gra when the cursor is on the plugin you want to delete. It
-- should open a vim.ui.select() dialog with available actions and
-- "Delete plugin-name" should be present. Choose it and the plugin is deleted
-- from disk.
