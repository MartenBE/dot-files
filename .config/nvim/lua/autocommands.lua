-- Autocmd adds to the list of autocommands regardless of whether they are
-- already present. When your .vimrc file is sourced twice, the autocommands will
-- appear twice. To avoid this, define your autocommands in a group, so that you
-- can easily clear them.
-- nvim_create_augroup(..., { clear = true }) is the right pattern for top-level
-- config-defined autocmds, because augroups let you clear and redefine them
-- safely when you re-source your config.

-- Auto resize splits when the terminal's window is resized.
vim.api.nvim_create_autocmd("VimResized", {
    group = vim.api.nvim_create_augroup("ResizeSplitOnTerminalResize", { clear = true }),
    command = "wincmd =",
})

-- Check if we need to reload the file when it changed.
vim.api.nvim_create_autocmd({ "FocusGained", "TermClose", "TermLeave", "VimResume" }, {
    group = vim.api.nvim_create_augroup("CheckTime", { clear = true }),
    callback = function()
        if vim.o.buftype ~= "nofile" then
            vim.cmd("checktime")
        end
    end,
})

-- Notification after file change.
-- https://vi.stackexchange.com/questions/13091/autocmd-event-for-autoread
vim.api.nvim_create_autocmd("FileChangedShellPost", {
    group = vim.api.nvim_create_augroup("NotifyFileChange", { clear = true }),
    callback = function()
        vim.notify(
            "File changed on disk at " .. os.date("%Y-%m-%d %H:%M:%S") .. ". Buffer reloaded.",
            vim.log.levels.WARN
        )
    end,
})

-- Highlight when yanking (copying) text.
vim.api.nvim_create_autocmd("TextYankPost", {
    group = vim.api.nvim_create_augroup("HighlightYankText", { clear = true }),
    callback = function()
        vim.highlight.on_yank()
    end,
})

-- Delete trailing whitespace on save.
vim.api.nvim_create_autocmd("BufWritePre", {
    group = vim.api.nvim_create_augroup("DeleteTrailingWhitespace", { clear = true }),
    callback = function()
        local view = vim.fn.winsaveview()
        vim.cmd([[keepjumps keeppatterns %s/\s\+$//e]])
        vim.fn.winrestview(view)
    end,
})

-- Auto create directory when saving a file.
vim.api.nvim_create_autocmd("BufWritePre", {
    group = vim.api.nvim_create_augroup("AutoCreateDirectory", { clear = true }),
    callback = function(event)
        local file = event.file
        if file == "" or file:match("^%a+://") then
            return
        end

        local dir = vim.fn.fnamemodify(vim.uv.fs_realpath(file) or file, ":p:h")
        if dir == "" then
            return
        end

        vim.fn.mkdir(dir, "p")
    end,
})
