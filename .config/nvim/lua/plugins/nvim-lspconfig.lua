return {
    "neovim/nvim-lspconfig",
    config = function()
        -- If you :source your config again, without clear = true, you’ll get duplicate autocmds firing multiple times.
        local lsp_attach_group = vim.api.nvim_create_augroup("lsp-attach", { clear = true })

        -- If you used clear = true here: opening a second buffer would delete autocmds from the first buffer classic bug
        local lsp_highlight_group = vim.api.nvim_create_augroup("lsp-highlight", { clear = false })
        local lsp_detach_group = vim.api.nvim_create_augroup("lsp-detach", { clear = false })
        -- local lsp_codelens_group = vim.api.nvim_create_augroup("lsp-codelens", { clear = false })

        vim.api.nvim_create_autocmd("LspAttach", {
            group = lsp_attach_group,
            callback = function(args)
                local client = vim.lsp.get_client_by_id(args.data.client_id)
                if not client then
                    return
                end

                local bufnr = args.buf

                vim.keymap.set("n", "grd", vim.lsp.buf.definition, { buffer = bufnr, desc = "Definition" })
                vim.keymap.set("n", "grD", vim.lsp.buf.declaration, { buffer = bufnr, desc = "Declaration" })
                vim.keymap.set("n", "grs", vim.lsp.buf.signature_help, { buffer = bufnr, desc = "Signature Help" })

                -- if client:supports_method("textDocument/codeLens") then
                --     vim.api.nvim_create_autocmd({ "BufEnter", "InsertLeave" }, {
                --         group = lsp_codelens_group,
                --         buffer = bufnr,
                --         callback = vim.lsp.codelens.refresh,
                --     })
                -- end

                if client:supports_method("textDocument/completion") then
                    vim.lsp.completion.enable(true, client.id, bufnr, {
                        autotrigger = true,
                    })

                    vim.keymap.set("i", "<C-space>", vim.lsp.completion.get, { desc = "Trigger autocompletion" })
                end

                if client:supports_method("textDocument/documentHighlight") then
                    vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
                        group = lsp_highlight_group,
                        buffer = bufnr,
                        callback = vim.lsp.buf.document_highlight,
                    })

                    vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
                        group = lsp_highlight_group,
                        buffer = bufnr,
                        callback = vim.lsp.buf.clear_references,
                    })

                    vim.api.nvim_create_autocmd("LspDetach", {
                        group = lsp_detach_group,
                        buffer = bufnr,
                        callback = function(args2)
                            vim.lsp.buf.clear_references()
                            vim.api.nvim_clear_autocmds({
                                group = lsp_highlight_group,
                                buffer = args2.buf,
                            })
                        end,
                    })
                end

                if client:supports_method("textDocument/inlayHint") then
                    vim.keymap.set("n", "<leader>th", function()
                        local is_enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = bufnr })
                        vim.lsp.inlay_hint.enable(not is_enabled, { bufnr = bufnr })
                    end, { buffer = bufnr, desc = "Toggle inlay hints" })

                    vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
                end

                if client:supports_method("textDocument/inlineCompletion") then
                    vim.keymap.set("i", "<M-l>", function()
                        if not vim.lsp.inline_completion.get() then
                            return "<Escape><Right>"
                        end
                    end, { expr = true, desc = "Accept the current inline completion" })

                    vim.lsp.inline_completion.enable(true, { bufnr = bufnr })
                end

                if client:supports_method("textDocument/linkedEditingRange") then
                    vim.lsp.linked_editing_range.enable(true, { client_id = client.id })
                end
            end,
        })

        vim.api.nvim_create_autocmd("LspProgress", {
            callback = function(args)
                local client_id = args.data.client_id
                local client = vim.lsp.get_client_by_id(client_id)
                if not client then
                    return
                end

                local value = args.data.params.value
                local msg_id = ("progress-lsp-%s"):format(client_id)
                local title = ("[%s] %s"):format(client.name or client_id, value.title)
                local msg = value.message or "finished"

                if value.kind == "end" then
                    vim.api.nvim_echo({ { msg } }, false, {
                        id = msg_id,
                        kind = "progress",
                        source = "vim.lsp",
                        title = title,
                        status = "success",
                    })
                else -- "begin" or "report"
                    vim.api.nvim_echo({ { msg } }, false, {
                        id = msg_id,
                        kind = "progress",
                        source = "vim.lsp",
                        title = title,
                        status = "running",
                        percent = value.percentage,
                    })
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
