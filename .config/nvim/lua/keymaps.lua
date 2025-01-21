-- n: works in normal mode.
-- i: works in insert mode.
-- v: works in visual and select modes.
-- x: works in visual mode.
-- s: works in select mode.
-- c: works in command-line mode.
-- o: works in operator pending mode.
-- silent: prevents displaying the sequence of keys executed

-- TIP: Disable arrow keys in normal mode
-- vim.keymap.set("n", "<left>", "<cmd>echo "Use h to move!"<cr>")
-- vim.keymap.set("n", "<right>", "<cmd>echo "Use l to move!"<cr>")
-- vim.keymap.set("n", "<up>", "<cmd>echo "Use k to move!"<cr>")
-- vim.keymap.set("n", "<down>", "<cmd>echo "Use j to move!"<cr>")

-- Don't set insert mode keybindings with leader as this will introduce delays when typing, especially if the leader key is space.
-- If this happens, check the offending keymap with `:verbose imap <leader>`
-- https://www.reddit.com/r/neovim/comments/y12zjk/when_setting_space_as_leader_then_there_is_a/

-- Disable arrow keys in normal mode
vim.keymap.set("n", "<left>", '<cmd>echo "Don\'t use the arrow keys, use h to move!"<cr>')
vim.keymap.set("n", "<right>", '<cmd>echo "Don\'t use the arrow keys, use l to move!"<cr>')
vim.keymap.set("n", "<up>", '<cmd>echo "Don\'t use the arrow keys, use k to move!"<cr>')
vim.keymap.set("n", "<down>", '<cmd>echo "Don\'t use the arrow keys, use j to move!"<cr>')

vim.keymap.set("n", "<esc>", "<cmd>nohlsearch<cr>") -- Removes search highlight for current search
vim.keymap.set("n", "<leader><tab>", "<cmd>bn<cr>") -- Switch to next buffer
vim.keymap.set("n", "<leader>cw", "g<C-g>") -- Count words in buffer
vim.keymap.set("n", "<leader>q", "q") -- Remap recording
vim.keymap.set("n", "<leader>ws", "<cmd>set list!<cr>") -- Toggle view whitespace
vim.keymap.set("n", "<leader>ww", "<cmd>set wrap!<cr>") -- Toggle word wrap
vim.keymap.set("n", "q", "<Nop>") -- Remove original recording map

-- -- Indentation
-- ---- Indent
-- vim.keymap.set("i", "<S-Tab>", "<C-d>")
-- vim.keymap.set("n", "<S-Tab>", "<<")
-- vim.keymap.set("v", "<S-Tab>", "<gv")
-- ---- Unindent
-- vim.keymap.set("i", "<Tab>", "<C-t>")
-- vim.keymap.set("n", "<Tab>", ">>")
-- vim.keymap.set("v", "<Tab>", ">gv")
--
-- Comments
vim.keymap.set("n", "<leader>cc", "gcc")
vim.keymap.set("v", "<leader>c", "gc")

-- Custom functions
vim.keymap.set("n", "<leader>dr", "<cmd>lua draw_horizontal_rule()<cr>")
vim.keymap.set("n", "<leader>o", "<cmd>lua occur()<cr>")
vim.keymap.set("n", "<leader>th", "<cmd>lua ToggleLightDarkTheme()<cr>")

-- Plugin keymaps are specified in the plugin configuration files with the `key` key.
