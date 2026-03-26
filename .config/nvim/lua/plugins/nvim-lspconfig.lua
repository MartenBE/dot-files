return {
    "neovim/nvim-lspconfig",
    dependencies = {
        { "j-hui/fidget.nvim", opts = {} }, -- Useful status updates for LSP.
        "saghen/blink.cmp", -- Allows extra capabilities provided by blink.cmp
        "ibhagwan/fzf-lua",
    },
    config = function()
        local lsp_attach_group = vim.api.nvim_create_augroup("lsp-attach", { clear = true })
        --  This function gets run when an LSP attaches to a particular buffer.
        --  That is to say, every time a new file is opened that is associated with
        --  an lsp (for example, opening `main.rs` is associated with `rust_analyzer`) this
        --  function will be executed to configure the current buffer
        vim.api.nvim_create_autocmd("LspAttach", {
            group = lsp_attach_group,
            callback = function(args)
                local bufnr = args.buf
                local fzf_lua = require("fzf-lua")

                vim.keymap.set("n", "grd", fzf_lua.lsp_definitions, { buffer = bufnr, desc = "[G]oto [D]efinition" })
                vim.keymap.set("n", "grD", fzf_lua.lsp_declarations, { buffer = bufnr, desc = "[G]oto [D]eclaration" })
                vim.keymap.set("n", "grs", vim.lsp.buf.signature_help, { buffer = bufnr, desc = "Show signature" })

                local client = vim.lsp.get_client_by_id(args.data.client_id)
                if client then
                    if client.supports_method(vim.lsp.protocol.Methods.textDocument_inlayHint, { bufnr = bufnr }) then
                        vim.keymap.set("n", "<leader>th", function()
                            local is_enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr })
                            vim.lsp.inlay_hint.enable(not is_enabled, { bufnr = bufnr })
                        end, { desc = "Toggle inlay hints" })

                        -- rust-analyzer may provide incomplete/empty inlay hints by the time Neovim
                        -- calls the `on_attach` callback.
                        -- This workaround forces Neovim to redraw inlay hints if they are enabled,
                        -- https://github.com/neovim/neovim/issues/26511
                        vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
                        vim.defer_fn(function()
                            vim.lsp.inlay_hint.enable(false, { bufnr = bufnr })
                            vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
                        end, 3000)
                    end

                    if
                        client
                        and client.supports_method(
                            vim.lsp.protocol.Methods.textDocument_documentHighlight,
                            { bufnr = bufnr }
                        )
                    then
                        local lsp_highlight_group = vim.api.nvim_create_augroup("lsp-highlight", { clear = false })
                        vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
                            buffer = bufnr,
                            group = lsp_highlight_group,
                            callback = vim.lsp.buf.document_highlight,
                        })

                        vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
                            buffer = bufnr,
                            group = lsp_highlight_group,
                            callback = vim.lsp.buf.clear_references,
                        })

                        local lsp_detach_group = vim.api.nvim_create_augroup("lsp-detach", { clear = true })
                        vim.api.nvim_create_autocmd("LspDetach", {
                            group = lsp_detach_group,
                            callback = function(args2)
                                vim.lsp.buf.clear_references()
                                vim.api.nvim_clear_autocmds({
                                    group = lsp_highlight_group,
                                    buffer = args2.buf,
                                })
                            end,
                        })
                    end

                    -- if client.server_capabilities.codeLensProvider then
                    --     local lsp_codelens_group = vim.api.nvim_create_augroup("lsp-codelens", { clear = true })
                    --     vim.api.nvim_create_autocmd({ "BufEnter", "CursorHold", "InsertLeave" }, {
                    --         group = lsp_codelens_group,
                    --         buffer = bufnr,
                    --         callback = function()
                    --             vim.lsp.codelens.refresh()
                    --         end,
                    --     })
                    -- end
                end
            end,
        })

        -- https://github.com/neovim/nvim-lspconfig/blob/master/doc/configs.md
        local servers = {
            "ansiblels",
            "bashls",
            "clangd",
            "copilot",
            "cssls",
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
