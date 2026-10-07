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
    local parts = { diagnostic_signs[diagnostic.severity] }

    if diagnostic.source then
        table.insert(parts, shorter_source_names[diagnostic.source] or diagnostic.source)
    end

    if diagnostic.code then
        table.insert(parts, string.format("(%s)", diagnostic.code))
    end

    return string.format("%s: %s", table.concat(parts, " "), diagnostic.message)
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

    underline = true,
    severity_sort = true,
    update_in_insert = true,

    jump = {
        -- Auto open the float (just like `<C-w>d`), so you can easily read the errors when jumping with `[d` and `]d`
        on_jump = function(_, bufnr)
            vim.diagnostic.open_float({
                bufnr = bufnr,
                scope = "cursor",
                focus = false,
            })
        end,
    },
})

do
    -- https://neovim.io/doc/user/diagnostic.html#diagnostic-handlers-example
    -- Collapse multiple diagnostic signs into one sign per severity on each line.
    -- E.g. EEEEEWWWHH -> EWH.
    local ns = vim.api.nvim_create_namespace("collapse_signs")
    local orig_signs_handler = vim.diagnostic.handlers.signs

    vim.diagnostic.handlers.signs = {
        show = function(_, bufnr, _, opts)
            local diagnostics = vim.diagnostic.get(bufnr)

            local signs_per_severity_per_line = {}
            for _, d in pairs(diagnostics) do
                local lnum = d.lnum
                local severity = d.severity

                signs_per_severity_per_line[lnum] = signs_per_severity_per_line[lnum] or {}
                signs_per_severity_per_line[lnum][severity] = signs_per_severity_per_line[lnum][severity] or {}

                table.insert(signs_per_severity_per_line[lnum][severity], d)
            end

            local filtered_diagnostics = {}
            for _, signs_per_line in pairs(signs_per_severity_per_line) do
                for _, signs_per_severity in pairs(signs_per_line) do
                    table.insert(filtered_diagnostics, signs_per_severity[1])
                end
            end

            orig_signs_handler.show(ns, bufnr, filtered_diagnostics, opts)
        end,
        hide = function(_, bufnr)
            orig_signs_handler.hide(ns, bufnr)
        end,
    }
end
