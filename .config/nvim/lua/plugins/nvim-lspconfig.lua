return {
    -- Main LSP Configuration by https://github.com/nvim-lua/kickstart.nvim/blob/master/init.lua
    "neovim/nvim-lspconfig",
    dependencies = {
        { "j-hui/fidget.nvim", opts = {} }, -- Useful status updates for LSP.
        "saghen/blink.cmp", -- Allows extra capabilities provided by blink.cmp
    },
    config = function()
        --  This function gets run when an LSP attaches to a particular buffer.
        --  That is to say, every time a new file is opened that is associated with
        --  an lsp (for example, opening `main.rs` is associated with `rust_analyzer`) this
        --  function will be executed to configure the current buffer
        vim.api.nvim_create_autocmd("LspAttach", {
            group = vim.api.nvim_create_augroup("kickstart-lsp-attach", { clear = true }),
            callback = function(event)
                fzf_lua = require("fzf-lua")

                -- Jump to the definition of the word under your cursor
                vim.keymap.set("n", "grd", fzf_lua.lsp_definitions, { desc = "[G]oto [D]efinition" })

                -- Goto Declaration (this is distinct from Goto Definition)
                vim.keymap.set("n", "grd", vim.lsp.buf.declaration, { desc = "[G]oto [D]eclaration" })

                -- Find references for the word under your cursor
                vim.keymap.set("n", "grr", fzf_lua.lsp_references, { desc = "[G]oto [R]eferences" })

                -- Jump to the implementation of the word under your cursor
                vim.keymap.set("n", "gri", fzf_lua.lsp_implementations, { desc = "[G]oto [I]mplementation" })

                -- Show signature
                vim.keymap.set("n", "grs", vim.lsp.buf.signature_help, { desc = "Show signature" })
            end,
        })

        local servers = {
            "ansiblels",
            "bashls",
            "clangd",
            "cssls",
            "copilot-language-server",
            "docker_compose_language_service",
            "gradle_ls",
            "html",
            "jdtls",
            "jinja_lsp",
            "jsonls",
            "lua_ls",
            "nixd",
            "pyright",
            "rust_analyzer",
            "terraformls",
            "texlab",
            "ts_ls",
        }

        for _, server in ipairs(servers) do
            vim.lsp.enable(server)
        end
    end,
}
