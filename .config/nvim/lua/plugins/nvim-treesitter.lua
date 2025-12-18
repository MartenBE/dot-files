return {
    "nvim-treesitter/nvim-treesitter",
    dependencies = {
        {
            "nvim-treesitter/nvim-treesitter-textobjects",
            branch = "main",
            opts = {
                select = {
                    lookahead = true,
                },
            },
        },
    },
    lazy = false,
    branch = "main", -- Use 'main' branch to get latest updates as 'master' is deprecated
    build = ":TSUpdate",
    config = function() -- `opts = {}` doesn't work, see https://github.com/folke/lazy.nvim/issues/1917
        local ts = require("nvim-treesitter")

        ts.install({ "all" })

        local ignored_filetypes = {
            "checkhealth",
            "dap-repl",
            "dapui_breakpoints",
            "dapui_console",
            "dapui_hover",
            "dapui_watches",
            "dapui_scopes",
            "dapui_stacks",
            "fidget",
            "fyler",
            "Fyler",
            "fzflua_backdrop",
            "fzf",
            "help",
            "lazy_backdrop",
            "lazy",
            "man",
            "qf",
            "text",
        }

        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("EnableTreesitter", { clear = true }),
            desc = "Try to enable treesitter",
            pattern = "*",
            callback = function(event)
                local ft = event.match

                if vim.tbl_contains(ignored_filetypes, ft) then
                    return
                end

                local language = vim.treesitter.language.get_lang(ft) or ft
                local bufnr = event.buf

                local ok, err = pcall(function()
                    vim.treesitter.start(bufnr, language)
                    vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
                    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                end)

                if not ok then
                    vim.notify("Tree-sitter not available for " .. ft, vim.log.levels.WARN)
                end

                -- TODO install only treesitters I use?
                -- https://www.reddit.com/r/neovim/comments/1pndf9e/my_new_nvimtreesitter_configuration_for_the_main/?utm_source=share&utm_medium=web3x&utm_name=web3xcss&utm_term=1&utm_content=share_button
            end,
        })

        local tsto_select = require("nvim-treesitter-textobjects.select")
        vim.keymap.set({ "x", "o" }, "acc", function()
            require("nvim-treesitter-textobjects.select").select_textobject("@comment.outer", "textobjects")
        end, { desc = "comment" })
        vim.keymap.set({ "x", "o" }, "icc", function()
            require("nvim-treesitter-textobjects.select").select_textobject("@comment.inner", "textobjects")
        end, { desc = "comment" })
        vim.keymap.set({ "x", "o" }, "am", function()
            require("nvim-treesitter-textobjects.select").select_textobject("@function.outer", "textobjects")
        end, { desc = "method" })
        vim.keymap.set({ "x", "o" }, "im", function()
            require("nvim-treesitter-textobjects.select").select_textobject("@function.inner", "textobjects")
        end, { desc = "method" })
        vim.keymap.set({ "x", "o" }, "acl", function()
            require("nvim-treesitter-textobjects.select").select_textobject("@class.outer", "textobjects")
        end, { desc = "class" })
        vim.keymap.set({ "x", "o" }, "icl", function()
            require("nvim-treesitter-textobjects.select").select_textobject("@class.inner", "textobjects")
        end, { desc = "class" })
        vim.keymap.set({ "x", "o" }, "al", function()
            require("nvim-treesitter-textobjects.select").select_textobject("@local.scope", "locals")
        end, { desc = "local scope" })
    end,
}
