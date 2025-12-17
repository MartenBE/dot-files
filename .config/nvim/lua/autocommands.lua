-- Autocmd adds to the list of autocommands regardless of whether they are
-- already present. When your .vimrc file is sourced twice, the autocommands will
-- appear twice. To avoid this, define your autocommands in a group, so that you
-- can easily clear them.

vim.api.nvim_create_autocmd("BufWritePre", {
    group = vim.api.nvim_create_augroup("DeleteTrailingWhitespace", { clear = true }),
    callback = function()
        vim.cmd([[%s/\s\+$//e]])
    end,
})

-- Trigger `autoread` when files changes on disk
-- https://unix.stackexchange.com/questions/149209/refresh-changed-content-of-file-opened-in-vim/383044#383044
-- https://vi.stackexchange.com/questions/13692/prevent-focusgained-autocmd-running-in-command-line-editing-mode
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI" }, {
    group = vim.api.nvim_create_augroup("TriggerAutoRead", { clear = true }),
    command = [[
        if mode() !~ '\v(c|r.?|!|t)' && getcmdwintype() == ''
            checktime
        endif
    ]],
})

-- Notification after file change
-- https://vi.stackexchange.com/questions/13091/autocmd-event-for-autoread
vim.api.nvim_create_autocmd({ "FileChangedShellPost" }, {
    group = vim.api.nvim_create_augroup("NotifyFileChange", { clear = true }),
    callback = function()
        vim.api.nvim_echo(
            { { "File changed on disk at " .. os.date("%Y-%m-%d %H:%M:%S") .. ". Buffer reloaded.", "WarningMsg" } },
            false,
            {}
        )
    end,
})

-- Highlight when yanking (copying) text
vim.api.nvim_create_autocmd("TextYankPost", {
    group = vim.api.nvim_create_augroup("HighlightYankText", { clear = true }),
    callback = function()
        vim.highlight.on_yank()
    end,
})

-- Disable line numbers in terminal buffers
vim.api.nvim_create_autocmd("TermOpen", {
    group = vim.api.nvim_create_augroup("DisableLineNumbersInTerminal", { clear = true }),
    callback = function()
        vim.opt.number = false
        vim.opt.relativenumber = false
    end,
})

-- Open help and man in vertical split
vim.api.nvim_create_autocmd("BufWinEnter", {
    group = vim.api.nvim_create_augroup("HelpSplitVertical", { clear = true }),
    callback = function()
        if vim.bo.buftype == "help" or vim.bo.filetype == "man" then
            vim.cmd.wincmd("L")
        end
    end,
})

-- Auto resize splits when the terminal's window is resized
vim.api.nvim_create_autocmd("VimResized", {
    group = vim.api.nvim_create_augroup("ResizeSplitOnTerminalResize", { clear = true }),
    command = "wincmd =",
})

-- Syntax highlighting for dotenv files
vim.api.nvim_create_autocmd("BufRead", {
    group = vim.api.nvim_create_augroup("SyntaxHighlightingEnvFiles", { clear = true }),
    pattern = { ".env", ".env.*" },
    callback = function()
        vim.bo.filetype = "dosini"
    end,
})


-- Syntax highlighting for Vagrant files
vim.api.nvim_create_autocmd("BufRead", {
    group = vim.api.nvim_create_augroup("SyntaxHighlightingVagrantFiles", { clear = true }),
    pattern = "Vagrantfile",
    callback = function()
        vim.bo.filetype = "ruby"
    end,
})
