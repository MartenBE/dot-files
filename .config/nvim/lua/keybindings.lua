-- n: works in normal mode.
-- i: works in insert mode.
-- v: works in visual and select modes.
-- x: works in visual mode.
-- s: works in select mode.
-- c: works in command-line mode.
-- o: works in operator pending mode.
-- silent: prevents displaying the sequence of keys executed

-- TIP: Disable arrow keys in normal mode
-- vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!"<CR>')
-- vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!"<CR>')
-- vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!"<CR>')
-- vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!"<CR>')

vim.api.nvim_set_keymap("n", "<leader>ev", "<cmd>edit $MYVIMRC<cr>", {}) -- Quickly edit the vim config file
vim.api.nvim_set_keymap("n", "<leader>rv", "<cmd>source $MYVIMRC<cr>", {}) -- Quickly reload the vim config file
vim.api.nvim_set_keymap("n", "<Leader>s", "<cmd>split<cr>", {}) -- Split horizontally
vim.api.nvim_set_keymap("n", "<Leader>v", "<cmd>vsplit<cr>", {}) -- Split vertically
vim.api.nvim_set_keymap("n", "<Leader><Tab>", "<cmd>bn<cr>", {}) -- Switch to next buffer
vim.api.nvim_set_keymap("n", "<Leader>ws", "<cmd>set list!<cr>", {}) -- Toggle view whitespace
vim.api.nvim_set_keymap("n", "<leader>ww", "<cmd>set wrap!<cr>", {}) -- Toggle word wrap
vim.api.nvim_set_keymap("n", "<leader>/", "/search_disabled<cr>", {noremap = true, silent = true}) -- Removes search highlight for current search
vim.api.nvim_set_keymap("n", "<Leader>in", "gg=G", {}) -- Simply indent the buffer
vim.api.nvim_set_keymap("n", "<Leader>cw", "g<C-g>", {}) -- Count words in buffer
vim.api.nvim_set_keymap("n", "<Leader>dr", "<cmd>lua draw_horizontal_rule()<cr>", {})
vim.api.nvim_set_keymap("n", "<Tab>", ">>", {}) -- Indent
vim.api.nvim_set_keymap("n", "<S-Tab>", "<<", {}) -- Unindent
vim.api.nvim_set_keymap("i", "<S-Tab>", "<C-d>", {}) -- Unindent
vim.api.nvim_set_keymap("v", "<Tab>", ">gv", {}) -- Indent
vim.api.nvim_set_keymap("v", "<S-Tab>", "<gv", {}) -- Unindent
vim.api.nvim_set_keymap("n", "<Leader>q", "q", {noremap = true}) -- Remap recording
vim.api.nvim_set_keymap("n", "q", "<Nop>", {noremap = true}) -- Remove original recording map
vim.api.nvim_set_keymap("n", "<leader>e", "<cmd>NvimTreeToggle<cr>", {}) -- Toggle Nvim Tree plugin
vim.api.nvim_set_keymap("n", "<leader>o", "<cmd>lua occur()<cr>", {})
vim.api.nvim_set_keymap("n", "<leader>sv", "<cmd>ScrollViewToggle<cr>", {}) -- Toggle Nvim ScrollView plugin
vim.api.nvim_set_keymap('n', '<leader>tt', "<cmd>lua ToggleVscodeTheme()<CR>", { noremap = true, silent = true })

