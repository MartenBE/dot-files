-- TODO `:cfdo %s/old/new/g | update | bd`

--------------------------------------------------------------------------------

function insert_horizontal_rule(char, endcolumn)
    local row, column = unpack(vim.api.nvim_win_get_cursor(0))
    local line = vim.api.nvim_get_current_line()

    -- Determine char to draw the line with
    if not char then
        if not line or string.len(line) == 0 then
            vim.notify("ERROR: No char", vim.log.levels.ERROR)
            return
        end

        char = string.sub(line, -1)
    end

    -- Determine the end to where to draw the line
    if not endcolumn then
        local colorcolumn = vim.opt.colorcolumn:get()
        if not next(colorcolumn) then
            vim.notify("ERROR: No endcolumn and no colorcolumn", vim.log.levels.ERROR)
            return
        end

        local i = 1
        while i <= #colorcolumn and column > tonumber(colorcolumn[i]) do
            vim.notify(colorcolumn[i], vim.log.levels.INFO)
            i = i + 1
        end

        if i > #colorcolumn then
            vim.notify("ERROR: Current column is greater than all colorcolumn values", vim.log.levels.ERROR)
            return
        end

        endcolumn = tonumber(colorcolumn[i])
        vim.notify("INFO: Selected " .. endcolumn .. " from colorcolumn values as endcolumn", vim.log.levels.INFO)
    end

    amount_char = (endcolumn - string.len(line))
    vim.api.nvim_set_current_line(line .. string.rep(char, amount_char))
end

vim.api.nvim_create_user_command("InsertHorizontalRule", function(opts)
    local char = opts.fargs[1]
    local endcolumn = opts.fargs[2] and tonumber(opts.fargs[2]) or nil

    insert_horizontal_rule(char, endcolumn)
end, {
    nargs = "*",
    desc = "Extend current line with a repeated character",
})

--------------------------------------------------------------------------------

function toggle_light_dark_theme()
    if vim.opt.background:get() == "dark" then
        require("vscode").load("light")
        vim.opt.background = "light"
        vim.notify("Switched to light theme", vim.log.levels.INFO)
    else
        require("vscode").load("dark")
        vim.opt.background = "dark"
        vim.notify("Switched to dark theme", vim.log.levels.INFO)
    end
end

vim.api.nvim_create_user_command(
    "ToggleLightDarkTheme",
    toggle_light_dark_theme,
    { desc = "Toggle between light and dark themes" }
)

--------------------------------------------------------------------------------

function toggle_diagnostics()
    vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end

vim.api.nvim_create_user_command("ToggleDiagnostics", toggle_diagnostics, { desc = "Toggle diagnostics" })

--------------------------------------------------------------------------------

local function copy_to_clipboard(value)
    vim.fn.setreg("+", value)
    vim.notify(('Copied: "%s"'):format(value), vim.log.levels.INFO)
end

function copy_current_file_path()
    local path = vim.fn.expand("%:p")
    copy_to_clipboard(path)
end

vim.api.nvim_create_user_command("CopyLinePath", copy_current_file_path, { desc = "Copy file path to clipboard" })

function copy_current_file_path_with_line_number()
    local path = vim.fn.expand("%:p")
    local line_number = vim.fn.line(".")
    copy_to_clipboard(path .. ":" .. line_number)
end

vim.api.nvim_create_user_command(
    "CopyLinePathWithLineNumber",
    copy_current_file_path_with_line_number,
    { desc = "Copy file path and line number to clipboard" }
)

--------------------------------------------------------------------------------

-- https://github.com/neovim/neovim/issues/35303
local function pack_clean()
    local all_plugins = vim.pack.get()
    local unused_plugins = {}

    for _, plugin in ipairs(all_plugins) do
        if not plugin.active then
            table.insert(unused_plugins, plugin.spec.name)
        end
    end

    if #unused_plugins == 0 then
        print("No unused plugins.")
        return
    end

    print("The following plugins are unused:")
    for _, plugin_name in ipairs(unused_plugins) do
        print("- " .. plugin_name)
    end

    local choice = vim.fn.confirm("Remove unused plugins?", "&Yes\n&No", 2)
    if choice == 1 then
        vim.pack.del(unused_plugins)
    end
end

vim.api.nvim_create_user_command("PackClean", pack_clean, { desc = "Remove unused plugins" })
