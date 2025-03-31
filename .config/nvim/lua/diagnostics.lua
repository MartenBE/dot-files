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
    return string.format(
        "%s %s (%s): %s",
        diagnostic_signs[diagnostic.severity],
        shorter_source_names[diagnostic.source] or diagnostic.source,
        diagnostic.code,
        diagnostic.message
    )
end

vim.diagnostic.config({
    virtual_text = {
        spacing = 4,
        prefix = "",
        format = diagnostic_format,
    },
    signs = {
        text = diagnostic_signs,
    },
    virtual_lines = {
        current_line = true,
        format = diagnostic_format,
    },
    underline = true,
    severity_sort = true,
})
