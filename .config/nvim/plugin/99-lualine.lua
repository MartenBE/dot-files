vim.pack.add({ "https://github.com/nvim-lualine/lualine.nvim" })

--- @param min_win_width number truncates component when screen width is less then min_win_width
--- Return a function that can format the component accordingly.
--- https://github.com/nvim-lualine/lualine.nvim/wiki/Component-snippets
local function trunc_to_str(min_win_width, new_str)
    return function(str)
        local win_width = vim.fn.winwidth(0)
        if str ~= "" and win_width < min_win_width then
            return new_str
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

local function determine_color(is_inactive)
    if is_inactive then
        return { fg = "gray", gui = "strikethrough" }
    end
    return { fg = "gray" }
end

require("lualine").setup({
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
            {
                -- LSP clients
                function()
                    local clients = get_lsp_clients_for_current_buffer()
                    if vim.tbl_isempty(clients) then
                        return LSP_SYMBOLS.label
                    end

                    local names = {}
                    for _, c in ipairs(clients) do
                        local name = c.name

                        if name == "copilot" then
                            name = " "
                        end

                        table.insert(names, name)
                    end

                    return LSP_SYMBOLS.label .. ":" .. table.concat(names, ",")
                end,
                color = function()
                    return determine_color(vim.tbl_isempty(get_lsp_clients_for_current_buffer()))
                end,
                fmt = trunc_to_str(120, LSP_SYMBOLS.label),
            },
            {
                -- Treesitter grammar
                function()
                    return TREESITTER_SYMBOLS.label
                end,
                color = function()
                    return determine_color(vim.treesitter.highlighter.active[vim.api.nvim_get_current_buf()] == nil)
                end,
                fmt = trunc_to_str(120, TREESITTER_SYMBOLS.label),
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

                    return LINTER_SYMBOLS.label .. ":" .. table.concat(names, ",")
                end,
                color = function()
                    return determine_color(vim.tbl_isempty(get_configured_linters_for_current_buffer()))
                end,
                fmt = trunc_to_str(120, LINTER_SYMBOLS.label),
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
                        table.insert(names, f.name)
                    end

                    return FORMATTER_SYMBOLS.label .. ":" .. table.concat(names, ",")
                end,
                color = function()
                    return determine_color(vim.tbl_isempty(get_formatters_for_current_buffer()))
                end,
                fmt = trunc_to_str(120, FORMATTER_SYMBOLS.label),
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
})
