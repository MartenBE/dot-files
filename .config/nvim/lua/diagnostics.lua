local diagnostic_signs = {
    [vim.diagnostic.severity.ERROR] = DIAGNOSTIC_SYMBOLS.error,
    [vim.diagnostic.severity.WARN] = DIAGNOSTIC_SYMBOLS.warning,
    [vim.diagnostic.severity.INFO] = DIAGNOSTIC_SYMBOLS.info,
    [vim.diagnostic.severity.HINT] = DIAGNOSTIC_SYMBOLS.hint,
}

local shorter_source_names = {
    ["Lua Diagnostics."] = "Lua",
    ["Lua Syntax Check."] = "Lua",
}

local function diagnostic_format(diagnostic)
    local text = diagnostic_signs[diagnostic.severity]

    if diagnostic.source then
        -- Nerd Font signs need an additional space sometimes.
        text = text .. "  " .. (shorter_source_names[diagnostic.source] or diagnostic.source)
    end

    if diagnostic.code then
        text = text .. " [" .. diagnostic.code .. "]"
    end

    return text .. ": " .. diagnostic.message
end

-- `<C-w>d` shows diagnostic at cursor in a floating window.
vim.diagnostic.config({
    float = {
        format = diagnostic_format,
        scope = "cursor",
        suffix = "", -- No need for error code at the end, as it is provided by `diagnostic_format`.
    },

    signs = {
        text = diagnostic_signs,
    },

    virtual_text = {
        spacing = 0,
        prefix = "", -- No need for diagnostic signs at the beginning, as it is provided by `diagnostic_format`.
        format = function(diagnostic)
            return "<- " .. diagnostic_format(diagnostic, true)
        end,
    },

    underline = true,
    severity_sort = true,
    update_in_insert = true,

    jump = {
        -- Open the float after `[d` or `]d` so the full message is readable.
        on_jump = function(_, bufnr)
            vim.diagnostic.open_float({ bufnr = bufnr })
        end,
    },
})
