vim.pack.add({ "https://github.com/luukvbaal/statuscol.nvim" })

function test() end

-- https://neovim.io/doc/user/options/#'statuscolumn'
require("statuscol").setup({
    thousands = "_",
    segments = {
        {
            -- %s sign column for currently drawn line
            -- text = { "%s" },

            sign = {
                namespace = {
                    "diagnostic", -- Don't use `diagnostic/signs` as this is outdated: https://github.com/luukvbaal/statuscol.nvim/pull/171/.
                },
                name = {
                    "Dap.*", -- nvim-dap places legacy signs (sign_place); statuscol matches those by name, not namespace.
                },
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
            text = { "%C" },
            click = "v:lua.ScFa",
        },
        {
            text = { " " }, -- padding: nerd font chevrons render wider than 1 cell
        },
    },
})
