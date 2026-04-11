vim.pack.add({ "https://github.com/nvim-treesitter/nvim-treesitter" })

local ts = require("nvim-treesitter")
ts.install({ "all" })

vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("EnableTreesitter", { clear = true }),
    desc = "Enable treesitter",
    pattern = "*",
    callback = function(event)
        local ft = event.match
        local language = vim.treesitter.language.get_lang(ft) or ft

        if not vim.treesitter.language.add(language) then
            return
        end

        local bufnr = event.buf

        vim.treesitter.start(bufnr, language)
        -- vim.wo.foldmethod = "expr"
        -- vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
        vim.bo[bufnr].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"

        -- TODO install only treesitters I use?
        -- https://www.reddit.com/r/neovim/comments/1pndf9e/my_new_nvimtreesitter_configuration_for_the_main/?utm_source=share&utm_medium=web3x&utm_name=web3xcss&utm_term=1&utm_content=share_button
    end,
})

vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(args)
        local name, kind = args.data.spec.name, args.data.kind
        if name == "vim-dirtytalk" and (kind == "install" or kind == "update") then
            vim.cmd("TSUpdate")
        end
    end,
})

--------------------------------------------------------------------------------

vim.pack.add({ "https://github.com/nvim-treesitter/nvim-treesitter-textobjects" })

require("nvim-treesitter-textobjects").setup({
    select = {
        lookahead = true,
    },
})

local tsto_select = require("nvim-treesitter-textobjects.select")
vim.keymap.set({ "x", "o" }, "acc", function()
    tsto_select.select_textobject("@comment.outer", "textobjects")
end, { desc = "comment" })
vim.keymap.set({ "x", "o" }, "icc", function()
    tsto_select.select_textobject("@comment.inner", "textobjects")
end, { desc = "comment" })
vim.keymap.set({ "x", "o" }, "am", function()
    tsto_select.select_textobject("@function.outer", "textobjects")
end, { desc = "method" })
vim.keymap.set({ "x", "o" }, "im", function()
    tsto_select.select_textobject("@function.inner", "textobjects")
end, { desc = "method" })
vim.keymap.set({ "x", "o" }, "acl", function()
    tsto_select.select_textobject("@class.outer", "textobjects")
end, { desc = "class" })
vim.keymap.set({ "x", "o" }, "icl", function()
    tsto_select.select_textobject("@class.inner", "textobjects")
end, { desc = "class" })
vim.keymap.set({ "x", "o" }, "al", function()
    tsto_select.select_textobject("@local.scope", "locals")
end, { desc = "local scope" })

--------------------------------------------------------------------------------

vim.pack.add({ "https://github.com/nvim-treesitter/nvim-treesitter-context" })

require("treesitter-context").setup({})

vim.keymap.set("n", "grc", function()
    require("treesitter-context").go_to_context()
end, { desc = "Treesitter Context" })
