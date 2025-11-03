return {
    "nvim-lualine/lualine.nvim",
    dependencies = {
        "Mofiqul/vscode.nvim",
        "nvim-tree/nvim-web-devicons",
    },
    opts = {
        options = {
            theme = "vscode",
            section_separators = {
                left = POWERLINE_SYMBOLS.divider_left_full,
                right = POWERLINE_SYMBOLS.divider_right_full,
            },
            component_separators = {
                left = "",
                right = "",
            },
        },
        sections = {
            lualine_a = {
                {
                    "mode",
                    { "branch", icon = { "x", color = { fg = "green" } } },
                },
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
                        modified = FILE_SYMBOLS.modified,
                        readonly = FILE_SYMBOLS.readonly,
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
                    function()
                        if vim.treesitter.highlighter.active[vim.api.nvim_get_current_buf()] ~= nil then
                            return "TS"
                        end
                    end
                },
                {
                    "encoding",
                    show_bomb = true,
                },
                {
                    "fileformat",
                    symbols = {
                        unix = string.format("%s \\n", OS_SYMBOLS.linux),
                        dos = string.format("%s \\r\\n", OS_SYMBOLS.windows),
                        mac = string.format("%s \\r", OS_SYMBOLS.mac),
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
                        modified = string.format(" %s", FILE_SYMBOLS.modified),
                        alternate_file = string.format("%s ", FILE_SYMBOLS.alternate_file),
                        directory = string.format("%s", FILE_SYMBOLS.folder),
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
