vim.pack.add({ "https://github.com/neovim/nvim-lspconfig" })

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
            -- Already enabled with `vim.o.complete`.
            -- See: https://www.reddit.com/r/neovim/comments/1t4sfiz/comment/okawsc7/
            --
            -- vim.lsp.completion.enable(true, client.id, bufnr, {
            --     autotrigger = true,
            -- })

            vim.keymap.set(
                "i",
                "<C-space>",
                vim.lsp.completion.get,
                { buffer = bufnr, desc = "Trigger autocompletion" }
            )
        end

        if client:supports_method("textDocument/documentHighlight") then
            -- Prevent duplicate autocmds when multiple clients attach or a client restarts.
            vim.api.nvim_clear_autocmds({ group = lsp_highlight_group, buffer = bufnr })
            vim.api.nvim_clear_autocmds({ group = lsp_detach_group, buffer = bufnr })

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
                once = true,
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
            -- Close the completion menu after accepting, otherwise a later <CR> sends a pum <C-e>
            -- which restores the originally typed text and wipes the accepted suggestion.
            -- See the <CR> mapping in autocomplete.lua for more information.
            vim.keymap.set("i", "<M-l>", function()
                if not vim.lsp.inline_completion.get() then
                    -- return "<Esc><Right>"
                    return "<M-l>"
                end
                return vim.fn.pumvisible() == 1 and "<C-e>" or ""
            end, { buffer = bufnr, expr = true, desc = "Accept the current inline completion" })

            vim.keymap.set("i", "<C-e>", function()
                if not vim.lsp.inline_completion.get() then
                    return "<C-e>"
                end
                return vim.fn.pumvisible() == 1 and "<C-e>" or ""
            end, { buffer = bufnr, expr = true, desc = "Accept the current inline completion" })

            vim.lsp.inline_completion.enable(true, { bufnr = bufnr })
        end

        if client:supports_method("textDocument/foldingRange") then
            local win = vim.api.nvim_get_current_win()
            vim.wo[win][0].foldexpr = vim.lsp.foldexpr
        end

        if client:supports_method("textDocument/linkedEditingRange") then
            vim.lsp.linked_editing_range.enable(true, { client_id = client.id })
        end
    end,
})

local frame_index = 0
vim.api.nvim_create_autocmd("LspProgress", {
    group = vim.api.nvim_create_augroup("lsp-progress", { clear = true }),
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
        frame_index = frame_index % #LSP_SYMBOLS.indicator_frames + 1

        if value.kind == "end" then
            vim.api.nvim_echo({ { msg } }, false, {
                id = msg_id,
                kind = "progress",
                source = "vim.lsp",
                title = LSP_SYMBOLS.done .. " " .. title,
                status = "success",
            })
        else -- "begin" or "report"
            vim.api.nvim_echo({ { msg } }, false, {
                id = msg_id,
                kind = "progress",
                source = "vim.lsp",
                title = LSP_SYMBOLS.indicator_frames[frame_index] .. " " .. title,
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
    -- "copilot",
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
    -- "sqruff",
    "terraformls",
    "texlab",
    "ts_ls",
}

-- Run clippy instead of `cargo check` on save so clippy lints show up as diagnostics.
-- Nothing is lost: clippy runs the same compiler pass as `cargo check` (all rustc errors and
-- warnings still appear) and only adds its own lints on top.
vim.lsp.config("rust_analyzer", {
    settings = {
        ["rust-analyzer"] = {
            check = { command = "clippy" },
        },
    },
})

for _, server in ipairs(servers) do
    vim.lsp.enable(server)
end

-- Filepath completion through Neovim's built-in LSP completion.
-- TODO: https://github.com/neovim/neovim/discussions/38274.
vim.pack.add({ "https://github.com/antonk52/filepaths_ls.nvim" })
vim.lsp.enable("filepaths_ls")
