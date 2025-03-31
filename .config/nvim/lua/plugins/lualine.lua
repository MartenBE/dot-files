return {
    "nvim-lualine/lualine.nvim",
    dependencies = {
        "Mofiqul/vscode.nvim",
        "nvim-tree/nvim-web-devicons",
    },
    opts = {
        options = {
            theme = "vscode",
            -- component_separators = { left = "", right = "" },
            section_separators = { left = "", right = "" },
            component_separators = { left = "", right = "" },
            -- section_separators = { left = "", right = "" },
        },
        sections = {
            lualine_a = {
                { "mode" },
            },
            lualine_b = {
                { "branch" },
                { "diff" },
                {
                    "diagnostics",
                    symbols = {
                        error = string.format("%s ", DIAGNOSTIC_SYMBOLS.error),
                        warn = string.format("%s ", DIAGNOSTIC_SYMBOLS.warning),
                        info = string.format("%s ", DIAGNOSTIC_SYMBOLS.info),
                        hint = string.format("%s ", DIAGNOSTIC_SYMBOLS.hint),
                    },
                },
                { "searchcount" },
                { "selectioncount" },
            },
            lualine_c = {
                {
                    "filename",
                    newfile_status = true,
                    symbols = {
                        modified = GIT_SYMBOLS.modified,
                        readonly = "󰌾 ",
                        unnamed = "[No Name]",
                        newfile = "[New]",
                    },
                },
            },
            lualine_x = {
                { "copilot" },
                {
                    "lsp_status",
                    icon = "",
                    symbols = {
                        separator = "+",
                    },
                },
                {
                    "encoding",
                    show_bomb = true,
                },
                {
                    "fileformat",
                    symbols = {
                        unix = " \\n",
                        dos = " \\r\\n",
                        mac = " \\r",
                    },
                },
                { "filetype" },
            },
            lualine_y = {
                { "progress" },
            },
            lualine_z = {
                { "location" },
            },
        },
        tabline = {
            lualine_a = {
                {
                    "buffers",
                    symbols = {
                        modified = " ~",
                        alternate_file = "⮂ ",
                        directory = "",
                    },
                },
            },
            lualine_b = {},
            lualine_c = {},
            lualine_x = {},
            lualine_y = {},
            lualine_z = { "tabs" },
        },
    },
}
