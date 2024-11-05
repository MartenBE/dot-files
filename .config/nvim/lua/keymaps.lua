-- n: works in normal mode.
-- i: works in insert mode.
-- v: works in visual and select modes.
-- x: works in visual mode.
-- s: works in select mode.
-- c: works in command-line mode.
-- o: works in operator pending mode.
-- silent: prevents displaying the sequence of keys executed

-- TIP: Disable arrow keys in normal mode
-- vim.keymap.set("n", "<left>", "<cmd>echo "Use h to move!"<CR>")
-- vim.keymap.set("n", "<right>", "<cmd>echo "Use l to move!"<CR>")
-- vim.keymap.set("n", "<up>", "<cmd>echo "Use k to move!"<CR>")
-- vim.keymap.set("n", "<down>", "<cmd>echo "Use j to move!"<CR>")

-- Don't set insert mode keybindings with leader as this will introduce delays when typing, especially if the leader key is space.
-- If this happens, check the offending keymap with `:verbose imap <leader>`
-- https://www.reddit.com/r/neovim/comments/y12zjk/when_setting_space_as_leader_then_there_is_a/

vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.api.nvim_set_keymap("n", "<leader>ev", "<cmd>edit $MYVIMRC<cr><cmd>cd %:p:h<cr><cmd>e .<cr>", {}) -- Quickly edit the vim config file
vim.api.nvim_set_keymap("n", "<leader><Tab>", "<cmd>bn<cr>", {}) -- Switch to next buffer
vim.api.nvim_set_keymap("n", "<leader>ws", "<cmd>set list!<cr>", {}) -- Toggle view whitespace
vim.api.nvim_set_keymap("n", "<leader>ww", "<cmd>set wrap!<cr>", {}) -- Toggle word wrap
vim.api.nvim_set_keymap("n", "<leader>/", "/search_disabled<cr>", {noremap = true, silent = true}) -- Removes search highlight for current search
vim.api.nvim_set_keymap("n", "<leader>in", "gg=G", {}) -- Simply indent the buffer
vim.api.nvim_set_keymap("n", "<leader>cw", "g<C-g>", {}) -- Count words in buffer
vim.api.nvim_set_keymap("n", "<leader>dr", "<cmd>lua draw_horizontal_rule()<cr>", {})
vim.api.nvim_set_keymap("n", "<Tab>", ">>", {}) -- Indent
vim.api.nvim_set_keymap("n", "<S-Tab>", "<<", {}) -- Unindent
vim.api.nvim_set_keymap("i", "<S-Tab>", "<C-d>", {}) -- Unindent
vim.api.nvim_set_keymap("v", "<Tab>", ">gv", {}) -- Indent
vim.api.nvim_set_keymap("v", "<S-Tab>", "<gv", {}) -- Unindent
vim.api.nvim_set_keymap("n", "<leader>q", "q", {noremap = true}) -- Remap recording
vim.api.nvim_set_keymap("n", "q", "<Nop>", {noremap = true}) -- Remove original recording map
vim.api.nvim_set_keymap("n", "<leader>o", "<cmd>lua occur()<cr>", {})
vim.api.nvim_set_keymap("n", "<leader>tt", "<cmd>lua ToggleVscodeTheme()<CR>", { noremap = true, silent = true }) -- Toggle light/dark theme
vim.api.nvim_set_keymap("n", "\\", "<cmd>Neotree toggle<cr>", { noremap = true, silent = true }) -- Toggle Neotree plugin
vim.api.nvim_set_keymap("n", "<leader>g", "copilot#Accept()", {expr=true, silent=true}) -- Accept copilot suggestion
