-- EXPERIMENTAL UI2!

-- vim.o.cmdheight = 1 -- Backup for original behavior.

-- F: Don't show file info when opening a file.
-- S: Don't show search count when searching (lualine already shows this).
vim.o.shortmess = "FS"

require("vim._core.ui2").enable({
    enable = true,
    msg = {
        targets = {
            progress = "msg", -- Progress message emitted by nvim_echo().
        },
    },
})
