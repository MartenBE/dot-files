vim.pack.add({ "https://github.com/luukvbaal/statuscol.nvim" })

require("statuscol").setup({
    -- https://neovim.io/doc/user/options/#'statuscolumn'
    segments = {
        {
            -- %C fold column for currently drawn line
            text = { "%C" },
            click = "v:lua.ScFa",
        },
        {
            -- %s sign column for currently drawn line
            text = { "%s" },
            click = "v:lua.ScSa",
        },
        {
            -- %l line number column for currently drawn line
            text = { "%l" },
            click = "v:lua.ScLa",
        },
        {
            sign = { namespace = { "gitsigns" }, maxwidth = 1, auto = true },
        },
    },
})
