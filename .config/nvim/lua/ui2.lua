-- EXPERIMENTAL UI2!

-- vim.o.cmdheight = 1 -- Backup for original behavior.
vim.o.shortmess = "FS" -- F: Don't show file info when opening a file. S: Don't show search count when searching (lualine already shows this).

require("vim._core.ui2").enable({
    enable = true,
    msg = {
        msg = { timeout = 5000 },
        targets = {
            -- "cmd" → command line (floating input area)
            -- "cmd" → small message area (like notifications)
            -- "pager" → larger scrollable window (like :messages or errors)
            --
            -- https://neovim.io/doc/user/api-ui-events/#ui-messages
            -- https://github.com/neovim/neovim/issues/35654

            -- TODO: Somehow, everything from plugin/* falls under [""]?
            [""] = "cmd", -- Unknown
            empty = "cmd", -- Empty message (:echo ""), with empty content. Should clear messages sharing the 'cmdheight' area if it is the only message in a batch.
            bufwrite = "cmd", -- :write message
            confirm = "dialog", -- Message preceding a prompt (:confirm, confirm(), inputlist(), z=, ...)
            emsg = "cmd", -- Error (errors, internal error, :throw, ...)
            echo = "cmd", -- :echo message
            echomsg = "cmd", -- :echomsg message
            echoerr = "cmd", -- :echoerr message
            completion = "cmd", -- ins-completion-menu message
            list_cmd = "cmd", -- List output for various commands (:ls, :set, ...)
            lua_error = "cmd", -- Error in :lua code
            lua_print = "cmd", -- print() from :lua code
            progress = "msg", -- Progress message emitted by nvim_echo()
            rpc_error = "cmd", -- Error response from rpcrequest()
            quickfix = "cmd", -- Quickfix navigation message
            search_cmd = "cmd", -- Entered search command
            search_count = "cmd", -- Search count message ("S" flag of 'shortmess')
            shell_cmd = "cmd", -- :!cmd executed command
            shell_err = "cmd", -- :!cmd shell stderr output
            shell_out = "cmd", -- :!cmd shell stdout output
            shell_ret = "cmd", -- :!cmd shell return code
            typed_cmd = "cmd", -- Interactively typed command on the cmdline
            undo = "cmd", -- :undo and :redo message
            verbose = "cmd", -- 'verbose' message
            wildlist = "cmd", -- 'wildmode' "list" message
            wmsg = "cmd", -- Warning ("search hit BOTTOM", W10, ...)
        },
    },
})
