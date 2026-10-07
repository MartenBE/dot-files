-- Default keymaps: https://neovim.io/doc/user/vim_diff/#default-mappings.

-- n: works in normal mode.
-- i: works in insert mode.
-- v: works in visual and select modes.
-- x: works in visual mode.
-- s: works in select mode.
-- c: works in command-line mode.
-- o: works in operator pending mode.
-- silent: prevents displaying the sequence of keys executed

-- Don't set insert mode keybindings with leader as this will introduce delays when typing, especially if the leader key is space.
-- If this happens, check the offending keymap with `:verbose imap <leader>`
-- https://www.reddit.com/r/neovim/comments/y12zjk/when_setting_space_as_leader_then_there_is_a/

vim.keymap.set("n", "<C-c>", "<cmd>qa<cr>", { desc = "Quit all windows" })
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Scroll down and center cursor" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Scroll up and center cursor" })
vim.keymap.set("n", "<esc>", "<cmd>nohlsearch<cr>", { desc = "Removes search highlight for current search" })
vim.keymap.set("n", "<leader>P", '"+P', { desc = "Paste before cursor from system clipboard" })
vim.keymap.set("n", "<leader>cw", "g<C-g>", { desc = "Count words in buffer" })
vim.keymap.set("n", "<leader>ef", vim.diagnostic.open_float, { desc = "Open floating diagnostic message" })
vim.keymap.set("n", "<leader>el", vim.diagnostic.setloclist, { desc = "Open diagnostics list" })
vim.keymap.set("n", "<leader>p", '"+p', { desc = "Paste after cursor from system clipboard" })
vim.keymap.set("n", "<leader>s", "<cmd>vsplit<cr>", { desc = "Split horizontal" })
vim.keymap.set("n", "<leader>tl", "<cmd>set cursorcolumn!<cr>", { desc = "Toggle cursorcolumn" })
vim.keymap.set("n", "<leader>tsc", "<cmd>set spell!<cr>", { desc = "Toggle spell check" })
vim.keymap.set("n", "<leader>tws", "<cmd>set list!<cr>", { desc = "Toggle view whitespace" })
vim.keymap.set("n", "<leader>tww", "<cmd>set wrap!<cr>", { desc = "Toggle word wrap" })
vim.keymap.set("n", "<leader>v", "<cmd>split<cr>", { desc = "Split vertical" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Goto previous search result and center cursor" })
vim.keymap.set("n", "n", "nzzzv", { desc = "Goto next search result and center cursor" })
vim.keymap.set("x", "<", "<gv", { desc = "Indent left and stay in visual mode" })
vim.keymap.set("x", "<leader>y", '"+y', { desc = "Yank to system clipboard" })
vim.keymap.set("x", ">", ">gv", { desc = "Indent right and stay in visual mode" })

-- vim.diagnostic.jump(...)
-- vim.keymap.set("n", "]e", diagnostic_goto(true, "ERROR"), { desc = "Next Error" })
-- vim.keymap.set("n", "]E", diagnostic_goto(true, "ERROR"), { desc = "Last Error" })
-- vim.keymap.set("n", "[e", diagnostic_goto(false, "ERROR"), { desc = "Prev Error" })
-- vim.keymap.set("n", "[E", diagnostic_goto(false, "ERROR"), { desc = "First Error" })
-- vim.keymap.set("n", "]w", diagnostic_goto(true, "WARN"), { desc = "Next Warning" })
-- vim.keymap.set("n", "]W", diagnostic_goto(true, "WARN"), { desc = "Last Warning" })
-- vim.keymap.set("n", "[w", diagnostic_goto(false, "WARN"), { desc = "Prev Warning" })
-- vim.keymap.set("n", "[W", diagnostic_goto(false, "WARN"), { desc = "First Warning" })

-- By default, `p` in visual mode overwrites the unnamed register with the replaced text.
-- `P` in visual mode keeps the register, so you can paste the same text over and over.
vim.keymap.set("x", "p", "P", { desc = "Paste in visual mode without overwriting the default register" })

-- Custom functions
vim.keymap.set("n", "<leader>ir", "<cmd>InsertHorizontalRule<cr>", { desc = "Insert horizontal rule" })
vim.keymap.set("n", "<leader>td", "<cmd>ToggleDiagnostics<cr>", { desc = "Toggle diagnostics" })
vim.keymap.set("n", "dQ", "<cmd>ClearMulticursors<cr>", { desc = "clear all (multi)cursors" })

-- Make CmdLine act like GNU Readline.
-- C-n, C-p, C-u, C-w are already mapped correctly by default.
-- C-k is already mapped for tiling window navigation, so we won't use it here.
vim.keymap.set("c", "<C-a>", "<Home>") -- beginning of line
vim.keymap.set("c", "<C-b>", "<Left>") -- back char
vim.keymap.set("c", "<C-d>", "<Del>") -- delete char
vim.keymap.set("c", "<C-e>", "<End>") -- end of line
vim.keymap.set("c", "<C-f>", "<Right>") -- forward char
vim.keymap.set("c", "<M-b>", "<S-Left>") -- back word
vim.keymap.set("c", "<M-d>", "<S-Right><Del>") -- delete word forward
vim.keymap.set("c", "<M-f>", "<S-Right>") -- forward word

-- Plugin keymaps are specified in the plugin configuration files with the `key` key.
