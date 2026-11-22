vim.pack.add({ "https://github.com/nvim-lualine/lualine.nvim" })

vim.o.showcmd = false
vim.o.showmode = false

local DEFAULT_MIN_WIN_WIDTH = 120
local LIST_LABEL_SEPARATOR = ":"
local LIST_SEPARATOR = "+"

--- @param min_win_width number truncates component when screen width is less then min_win_width
--- Return a function that can format the component accordingly.
--- https://github.com/nvim-lualine/lualine.nvim/wiki/Component-snippets
local function shorthand_below_width(min_win_width, short_str)
    return function(str)
        if str == "" then
            return str
        end

        local win_width = vim.fn.winwidth(0)
        local str_width = vim.fn.strdisplaywidth(str)

        if win_width < min_win_width or str_width > win_width then
            return short_str
        end

        return str
    end
end

local function get_lsp_clients_for_current_buffer()
    local buf = vim.api.nvim_get_current_buf()
    local clients = vim.lsp.get_clients({ bufnr = buf })

    return clients or {}
end

local function get_formatters_for_current_buffer()
    local conform = require("conform")
    local buf = vim.api.nvim_get_current_buf()
    local formatters = conform.list_formatters_to_run(buf)

    return formatters or {}
end

local function get_configured_linters_for_current_buffer()
    local lint = require("lint")
    local ft = vim.bo[vim.api.nvim_get_current_buf()].filetype
    local configured_linters = lint.linters_by_ft[ft]

    return configured_linters or {}
end

local function get_running_linters_for_current_buffer()
    local lint = require("lint")

    return lint.get_running() or {}
end

local function determine_format(is_inactive)
    if is_inactive then
        return { gui = "strikethrough" }
    end
    return {}
end

require("lualine").setup({
    options = {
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
            { "mode" },
        },
        lualine_b = {
            {
                "branch",
                icon = POWERLINE_SYMBOLS.git_branch,
            },
            {
                "diff",
            },
            {
                "diagnostics",
                symbols = {
                    error = string.format("%s ", DIAGNOSTIC_SYMBOLS.error),
                    warn = string.format("%s ", DIAGNOSTIC_SYMBOLS.warning),
                    info = string.format("%s ", DIAGNOSTIC_SYMBOLS.info),
                    hint = string.format("%s ", DIAGNOSTIC_SYMBOLS.hint),
                },
            },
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
            {
                -- LSP clients
                function()
                    local clients = get_lsp_clients_for_current_buffer()
                    if vim.tbl_isempty(clients) then
                        return LSP_SYMBOLS.label
                    end

                    local names = {}
                    for _, c in ipairs(clients) do
                        local display_name = c.name

                        if display_name == "copilot" then
                            display_name = " "
                        elseif display_name == "filepaths_ls" then
                            display_name = "󰙅 "
                        end

                        table.insert(names, display_name)
                    end

                    table.sort(names)

                    return LSP_SYMBOLS.label .. LIST_LABEL_SEPARATOR .. table.concat(names, LIST_SEPARATOR)
                end,
                color = function()
                    return determine_format(vim.tbl_isempty(get_lsp_clients_for_current_buffer()))
                end,
                fmt = shorthand_below_width(DEFAULT_MIN_WIN_WIDTH, LSP_SYMBOLS.label),
            },
            {
                -- Treesitter grammar
                function()
                    return TREESITTER_SYMBOLS.label
                end,
                color = function()
                    return determine_format(vim.treesitter.highlighter.active[vim.api.nvim_get_current_buf()] == nil)
                end,
                fmt = shorthand_below_width(DEFAULT_MIN_WIN_WIDTH, TREESITTER_SYMBOLS.label),
            },
            {
                -- Linters
                function()
                    local configured_linters = get_configured_linters_for_current_buffer()
                    local running_linters = get_running_linters_for_current_buffer()

                    if vim.tbl_isempty(configured_linters) then
                        return LINTER_SYMBOLS.label
                    end

                    local names = {}
                    for _, name in ipairs(configured_linters) do
                        local display_name = name

                        if vim.tbl_contains(running_linters, name) then
                            display_name = display_name .. " 󱥸 "
                        end

                        table.insert(names, display_name)
                    end

                    table.sort(names)

                    return LINTER_SYMBOLS.label .. LIST_LABEL_SEPARATOR .. table.concat(names, LIST_SEPARATOR)
                end,
                color = function()
                    return determine_format(vim.tbl_isempty(get_configured_linters_for_current_buffer()))
                end,
                fmt = shorthand_below_width(DEFAULT_MIN_WIN_WIDTH, LINTER_SYMBOLS.label),
            },
            {
                -- Formatters
                function()
                    local formatters = get_formatters_for_current_buffer()
                    if vim.tbl_isempty(formatters) then
                        return FORMATTER_SYMBOLS.label
                    end

                    local names = {}
                    for _, f in ipairs(formatters) do
                        local display_name = f.name

                        if display_name == "trim_newlines" then
                            display_name = " "
                        elseif display_name == "trim_whitespace" then
                            display_name = "󱁐 "
                        end

                        table.insert(names, display_name)
                    end

                    table.sort(names)

                    return FORMATTER_SYMBOLS.label .. LIST_LABEL_SEPARATOR .. table.concat(names, LIST_SEPARATOR)
                end,
                color = function()
                    return determine_format(vim.tbl_isempty(get_formatters_for_current_buffer()))
                end,
                fmt = shorthand_below_width(DEFAULT_MIN_WIN_WIDTH, FORMATTER_SYMBOLS.label),
            },
            {
                "filetype",
                colored = false,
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
        },
        lualine_y = {
            {
                "searchcount",
                fmt = function(str) -- Strip the brackets from the searchcount string, e.g. [1/10] -> 1/10.
                    if not str or str == "" then
                        return ""
                    end

                    if str:sub(1, 1) == "[" and str:sub(-1) == "]" then
                        str = str:sub(2, -2)
                    end

                    return str
                end,
                icon = LUALINE_SYMBOLS.searchcount,
            },
            {
                "selectioncount",
                icon = LUALINE_SYMBOLS.selectioncount,
            },
        },
        lualine_z = {
            { "location" },
            { "progress" },
        },
    },
    tabline = {
        lualine_a = {
            {
                "buffers",
                mode = 2,
                buffers_color = {
                    inactive = "lualine_b_normal",
                },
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
        lualine_z = {
            -- {
            --     "tabs",
            --     mode = 2,
            --     tabs_color = {
            --         inactive = "lualine_b_normal",
            --     },
            --     symbols = {
            --         modified = string.format(" %s", FILE_SYMBOLS.modified),
            --     },
            -- },
        },
    },
})
