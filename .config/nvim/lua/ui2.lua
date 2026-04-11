-- EXPERIMENTAL UI2!

-- vim.o.cmdheight = 1 -- Backup for original behavior.
vim.o.shortmess = "F" -- Don't show file info when opening a file.

require("vim._core.ui2").enable({
    enable = true,
    msg = {
        msg = { timeout = 5000 },
        -- targets = {
        --     -- "cmd" → command line (floating input area)
        --     -- "msg" → small message area (like notifications)
        --     -- "pager" → larger scrollable window (like :messages or errors)
        --     --
        --     -- https://neovim.io/doc/user/api-ui-events/#ui-messages
        --     -- https://github.com/neovim/neovim/issues/35654
        --
        --     -- TODO: Somehow, everything from plugin/* falls under [""]?
        --     [""] = "cmd", -- Unknown
        --
        --     empty = "msg", -- Empty message (:echo ""), with empty content. Should clear messages sharing the 'cmdheight' area if it is the only message in a batch.
        --     bufwrite = "msg", -- :write message
        --     confirm = "dialog", -- Message preceding a prompt (:confirm, confirm(), inputlist(), z=, ...)
        --     emsg = "msg", -- Error (errors, internal error, :throw, ...)
        --     echo = "msg", -- :echo message
        --     echomsg = "msg", -- :echomsg message
        --     echoerr = "msg", -- :echoerr message
        --     completion = "msg", -- ins-completion-menu message
        --     list_cmd = "msg", -- List output for various commands (:ls, :set, ...)
        --     lua_error = "msg", -- Error in :lua code
        --     lua_print = "msg", -- print() from :lua code
        --     progress = "msg", -- Progress message emitted by nvim_echo()
        --     rpc_error = "msg", -- Error response from rpcrequest()
        --     quickfix = "msg", -- Quickfix navigation message
        --     search_cmd = "msg", -- Entered search command
        --     search_count = "msg", -- Search count message ("S" flag of 'shortmess')
        --     shell_cmd = "msg", -- :!cmd executed command
        --     shell_err = "msg", -- :!cmd shell stderr output
        --     shell_out = "msg", -- :!cmd shell stdout output
        --     shell_ret = "msg", -- :!cmd shell return code
        --     typed_cmd = "msg", -- Interactively typed command on the cmdline
        --     undo = "msg", -- :undo and :redo message
        --     verbose = "msg", -- 'verbose' message
        --     wildlist = "msg", -- 'wildmode' "list" message
        --     wmsg = "msg", -- Warning ("search hit BOTTOM", W10, ...)
        -- },
    },
})
