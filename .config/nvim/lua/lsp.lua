-- -- conform.nvim
-- "black",
-- "isort",
-- "prettier",
-- "stylua",
-- -- nvim-lint.nvim
-- "markdownlint-cli2",
-- "shellcheck",
-- "yamllint",

vim.lsp.enable({
    -- "ansiblels",
    -- "bashls",
    -- "clangd",
    -- "cssls",
    -- "docker_compose_language_service",
    -- "gradle_ls",
    -- "html",
    -- "jinja_lsp",
    -- "jsonls",
    "lua_ls",
    -- "pyright",
    -- "rust_analyzer",
    -- "terraformls",
    -- "texlab",
    -- "ts_ls",
})

vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("LspAttachKeybindings", { clear = true }),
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
    end,
})
