return {
    -- Main LSP Configuration by https://github.com/nvim-lua/kickstart.nvim/blob/master/init.lua
    "neovim/nvim-lspconfig",
    config = function()
        --  This function gets run when an LSP attaches to a particular buffer.
        --    That is to say, every time a new file is opened that is associated with
        --    an lsp (for example, opening `main.rs` is associated with `rust_analyzer`) this
        --    function will be executed to configure the current buffer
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
            end,
        })

        -- LSP servers and clients are able to communicate to each other what features they support. By default, Neovim doesn"t support everything that is in the LSP specification. When you add nvim-cmp, luasnip, etc. Neovim now has *more* capabilities. So, we create new capabilities with nvim cmp, and then broadcast that to the servers.
        local capabilities = vim.lsp.protocol.make_client_capabilities()
        capabilities = vim.tbl_deep_extend("force", capabilities, require("blink.cmp").get_lsp_capabilities())

        vim.lsp.enable("ansiblels")
        vim.lsp.enable("bashls")
        vim.lsp.enable("clangd")
        vim.lsp.enable("cssls")
        vim.lsp.enable("docker_compose_language_service")
        vim.lsp.enable("gradle_ls")
        vim.lsp.enable("html")
        vim.lsp.enable("jinja_lsp")
        vim.lsp.enable("jsonls")
        vim.lsp.enable("lua_ls")
        vim.lsp.enable("nixd")
        vim.lsp.enable("pyright")
        vim.lsp.enable("rust_analyzer")
        vim.lsp.enable("terraformls")
        vim.lsp.enable("texlab")
        vim.lsp.enable("ts_ls")
    end,
}
