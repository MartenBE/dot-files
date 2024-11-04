return {
    "nvim-lualine/lualine.nvim",
    dependencies = {
        "nvim-tree/nvim-web-devicons",
    },
    config = function()
        require("lualine").setup({
            options= {
                theme = "vscode",
            },
            sections = {
                lualine_a = {
                    {"mode"}
                },
                lualine_b = {
                    {"branch"},
                    {"diff"},
                    {"diagnostics"},
                },
                lualine_c = {
                    {
                        "filename",
                        newfile_status = true,
                        symbols = {
                            modified = '●',
                            readonly = '🔒',
                            unnamed = '[No Name]',
                            newfile = '[New]',
                        },
                    },
                },
                lualine_x = {
                    {
                        "encoding",
                        show_bomb = true,
                    },
                    {"fileformat"},
                    {"filetype"},
                },
                lualine_y = {
                    {"progress"},
                },
                lualine_z = {
                    {"location"},
                },
            },
        })
    end,
}