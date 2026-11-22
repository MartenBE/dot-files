vim.pack.add({ "https://github.com/luukvbaal/statuscol.nvim" })

function test() end

-- https://neovim.io/doc/user/options/#'statuscolumn'
require("statuscol").setup({
    thousands = "_",
    segments = {
        {
            -- %s sign column for currently drawn line
            -- text = { "%s" },

            -- Don't use `diagnostic/signs` as this is outdated: https://github.com/luukvbaal/statuscol.nvim/pull/171/.
            sign = {
                namespace = { "diagnostic" },
            },

            click = "v:lua.ScSa",
        },
        {
            -- %l line number column for currently drawn line
            -- text = { "%l" },

            text = { require("statuscol.builtin").lnumfunc }, -- Needed for statuscol functionality like `thousands`.
            click = "v:lua.ScLa",
        },
        {
            sign = {
                namespace = { "gitsigns" },
            },
        },
        {
            -- %C fold column for currently drawn line
            -- text = { "%C" },

            text = { require("statuscol.builtin").foldfunc }, -- Needed for statuscol functionality like do not print the fold depth digits.
            click = "v:lua.ScFa",
        },
        {
            text = { " " }, -- padding: nerd font chevrons render wider than 1 cell
        },
    },
})
