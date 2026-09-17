-- Autocmd adds to the list of autocommands regardless of whether they are
-- already present. When your .vimrc file is sourced twice, the autocommands will
-- appear twice. To avoid this, define your autocommands in a group, so that you
-- can easily clear them.
-- nvim_create_augroup(..., { clear = true }) is the right pattern for top-level
-- config-defined autocmds, because augroups let you clear and redefine them
-- safely when you re-source your config.

vim.api.nvim_create_autocmd({ "BufWinEnter", "WinEnter" }, {
    group = vim.api.nvim_create_augroup("HighlightNonAscii", { clear = true }),
    callback = function(event)
        local buftype = vim.bo[event.buf].buftype
        local existing
        for _, m in ipairs(vim.fn.getmatches()) do
            if m.group == "NonAscii" then
                existing = m.id
                break
            end
        end

        -- matchadd() is window-local, not buffer-local, so a match added for a
        -- normal buffer lingers when that window's buffer is swapped for a
        -- special one (e.g. Fyler reusing the window). Clear it in that case.
        if buftype ~= nil and buftype ~= "" then
            if existing then
                vim.fn.matchdelete(existing)
            end
            return
        end

        if not existing then
            vim.fn.matchadd("NonAscii", "[^\\x00-\\x7F]", 200)
        end
    end,
})

-- Auto resize splits when the terminal's window is resized.
vim.api.nvim_create_autocmd("VimResized", {
    group = vim.api.nvim_create_augroup("ResizeSplitOnTerminalResize", { clear = true }),
    command = "wincmd =",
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
        vim.hl.hl_op()
    end,
})
vim.api.nvim_create_autocmd("TextPutPost", {
    group = vim.api.nvim_create_augroup("HighlightYankText", { clear = true }),
    callback = function()
        vim.hl.hl_op()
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

        vim.fs.mkdir(dir, {
            parents = true,
        })
    end,
})
