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
vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })
vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Scroll up and center cursor" })
vim.keymap.set("n", "<esc>", "<cmd>nohlsearch<cr>", { desc = "Removes search highlight for current search" })
vim.keymap.set("n", "<leader>/", 'viw"-y:%s/<C-r>-/<C-r>-/g<Left><Left>')
vim.keymap.set("n", "<leader>P", '"+P', { desc = "Paste before cursor from system clipboard" })
vim.keymap.set("n", "<leader>cw", "g<C-g>", { desc = "Count words in buffer" })
vim.keymap.set("n", "<leader>ef", vim.diagnostic.open_float, { desc = "Open floating diagnostic message" })
vim.keymap.set("n", "<leader>el", vim.diagnostic.setloclist, { desc = "Open diagnostics list" })
vim.keymap.set("n", "<leader>p", '"+p', { desc = "Paste after cursor from system clipboard" })
vim.keymap.set("n", "<leader>s", "<cmd>vsplit<cr>", { desc = "Split horizontal" })
vim.keymap.set("n", "<leader>tl", "<cmd>set cursorcolumn!<cr>", { desc = "Toggle cursorcolumn" })
vim.keymap.set("n", "<leader>ts", "<cmd>set list!<cr>", { desc = "Toggle view whitespace" })
vim.keymap.set("n", "<leader>tw", "<cmd>set wrap!<cr>", { desc = "Toggle word wrap" })
vim.keymap.set("n", "<leader>v", "<cmd>split<cr>", { desc = "Split vertical" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Goto previous search result and center cursor" })
vim.keymap.set("n", "n", "nzzzv", { desc = "Goto next search result and center cursor" })
vim.keymap.set("v", "<leader>/", '"-y:%s/<C-r>-/<C-r>-/g<Left><Left>')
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

-- By default, Neovim will overwrite your paste register if you paste over some text.
-- This keymap stops that behavior and you retain your original paste register to continue to apply the same changes over and over.
-- This can also be done using `ciw <C-r>0` (e.g. to replace a word) in normal mode without this keymap, but this is more intuitive in visual mode.
vim.keymap.set("x", "p", '"_dP', { desc = "Paste in visual mode without overwriting the default register" })

-- TODO: https://github.com/neovim/neovim/issues/38940
vim.keymap.set("n", "<leader>r", function()
    local session = vim.fn.stdpath("state") .. "/restart_session.vim"
    vim.cmd("mksession! " .. vim.fn.fnameescape(session))
    vim.cmd("restart source " .. vim.fn.fnameescape(session))
end, { desc = "Restart Neovim" })

-- Custom functions
vim.keymap.set("n", "<leader>ir", "<cmd>InsertHorizontalRule<cr>", { desc = "Insert horizontal rule" })
vim.keymap.set("n", "<leader>td", "<cmd>ToggleDiagnostics<cr>", { desc = "Toggle diagnostics" })
vim.keymap.set("n", "<leader>tt", "<cmd>ToggleBetweenLightDarkTheme<cr>", { desc = "Toggle between light/dark theme" })

-- Make CmdLine act like GNU Readline.
-- C-n, C-p, C-u, C-w are already mapped correctly by default.
-- C-k is already mapped for tiling window navigation, so we won't use it here.
vim.keymap.set("c", "<C-a>", "<Home>", { noremap = true }) -- beginning of line
vim.keymap.set("c", "<C-b>", "<Left>", { noremap = true }) -- back char
vim.keymap.set("c", "<C-d>", "<Del>", { noremap = true }) -- delete char
vim.keymap.set("c", "<C-e>", "<End>", { noremap = true }) -- end of line
vim.keymap.set("c", "<C-f>", "<Right>", { noremap = true }) -- forward char
vim.keymap.set("c", "<M-b>", "<S-Left>", { noremap = true }) -- back word
vim.keymap.set("c", "<M-d>", "<S-Right><Del>", { noremap = true }) -- delete word forward
vim.keymap.set("c", "<M-f>", "<S-Right>", { noremap = true }) -- forward word

-- Plugin keymaps are specified in the plugin configuration files with the `key` key.
