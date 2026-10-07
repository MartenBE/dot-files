-- See "vim.pack-events".
-- Must be defined before vim.pack.add() so it also runs on the first install.
vim.api.nvim_create_autocmd("PackChanged", {
    group = vim.api.nvim_create_augroup("UpdateTreesitterParsers", { clear = true }),
    callback = function(args)
        local name, kind = args.data.spec.name, args.data.kind

        -- `kind == "install"` not needed here as `:TSUpdate` only updates parsers that are already installed.
        if name == "nvim-treesitter" and kind == "update" then
            if not args.data.active then
                vim.cmd.packadd("nvim-treesitter")
            end
            vim.cmd("TSUpdate")
        end
    end,
})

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
        vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
        vim.wo[0][0].foldmethod = 'expr'
        vim.bo[bufnr].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end,
})

--------------------------------------------------------------------------------

vim.pack.add({ "https://github.com/nvim-treesitter/nvim-treesitter-textobjects" })

require("nvim-treesitter-textobjects").setup({
    select = {
        lookahead = true,
    },
})

-- https://github.com/nvim-treesitter/nvim-treesitter-textobjects/blob/main/BUILTIN_TEXTOBJECTS.md

local tsto_select = require("nvim-treesitter-textobjects.select")
vim.keymap.set({ "x", "o" }, "acc", function()
    tsto_select.select_textobject("@comment.outer", "textobjects")
end, { desc = "Comment" })
vim.keymap.set({ "x", "o" }, "icc", function()
    tsto_select.select_textobject("@comment.inner", "textobjects")
end, { desc = "Comment" })
vim.keymap.set({ "x", "o" }, "am", function()
    tsto_select.select_textobject("@function.outer", "textobjects")
end, { desc = "Method" })
vim.keymap.set({ "x", "o" }, "im", function()
    tsto_select.select_textobject("@function.inner", "textobjects")
end, { desc = "Method" })
vim.keymap.set({ "x", "o" }, "acl", function()
    tsto_select.select_textobject("@class.outer", "textobjects")
end, { desc = "Class" })
vim.keymap.set({ "x", "o" }, "icl", function()
    tsto_select.select_textobject("@class.inner", "textobjects")
end, { desc = "Class" })
vim.keymap.set({ "x", "o" }, "as", function()
    tsto_select.select_textobject("@local.scope", "locals")
end, { desc = "Local scope" })

--------------------------------------------------------------------------------

vim.pack.add({ "https://github.com/nvim-treesitter/nvim-treesitter-context" })

require("treesitter-context").setup({
    separator = "─",
})

vim.keymap.set("n", "grc", function()
    require("treesitter-context").go_to_context()
end, { desc = "Treesitter Context" })
