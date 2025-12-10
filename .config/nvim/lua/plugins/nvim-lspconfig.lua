return {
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
            group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
            callback = function(args)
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

                local client = vim.lsp.get_client_by_id(args.data.client_id)
                if client.server_capabilities.inlayHintProvider then
                    vim.keymap.set("n", "grh", function()
                        vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
                    end, { desc = "Toggle inlay hints" })

                    -- rust-analyzer may provide incomplete/empty inlay hints by the time Neovim
                    -- calls the `on_attach` callback.
                    -- This workaround forces Neovim to redraw inlay hints if they are enabled,
                    -- https://github.com/neovim/neovim/issues/26511
                    vim.lsp.inlay_hint.enable(true)
                    vim.defer_fn(function()
                        vim.lsp.inlay_hint.enable(false)
                        vim.lsp.inlay_hint.enable(true)
                    end, 3000)
                end
            end,
        })

        local servers = {
            "ansiblels",
            "bashls",
            "clangd",
            "cssls",
            -- "copilot",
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
