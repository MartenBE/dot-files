local default_formatters = {
    "trim_whitespace",
    "trim_newlines",
}

return {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    keys = {
        {
            "gq",
            function()
                local conform = require("conform")
                local bufnr = vim.api.nvim_get_current_buf()
                local formatters, lsp = conform.list_formatters_to_run(bufnr)

                local formatter_names = vim.tbl_map(function(fmt)
                    return fmt.name
                end, formatters)
                local has_formatters = #formatters > 0

                if has_formatters then
                    conform.format({
                        bufnr = bufnr,
                    })

                    local non_default_formatters = vim.tbl_filter(function(name)
                        return not vim.tbl_contains(default_formatters, name)
                    end, formatter_names)
                    local has_non_default_formatters = #non_default_formatters > 0

                    if has_non_default_formatters then
                        local msg = "Formatted by conform using " .. table.concat(formatter_names, ", ")
                        if lsp then
                            msg = msg .. " (LSP)"
                        end
                        msg = msg .. "."

                        vim.notify(msg, vim.log.levels.INFO)
                        return
                    end
                end

                local view = vim.fn.winsaveview()
                vim.cmd("silent keepjumps normal! gg=G")
                vim.fn.winrestview(view)

                if has_formatters then
                    vim.notify(
                        "Formatted by conform using "
                            .. table.concat(formatter_names, ", ")
                            .. ", then by treesitter/indentexpr.",
                        vim.log.levels.INFO
                    )
                else
                    vim.notify("Formatted by treesitter/indentexpr.", vim.log.levels.INFO)
                end
            end,
            mode = { "n", "v" },
            desc = "Format buffer",
        },
    },
    opts = {
        default_format_opts = {
            -- `never`: never use the LSP for formatting (default).
            -- `fallback`: LSP formatting is used when no other formatters are available.
            -- `prefer`: use only LSP formatting when available.default_formatter_set
            -- `first`: LSP formatting is used when available and then other formatters.
            -- `last`: other formatters are used then LSP formatting when available.
            lsp_format = "fallback",
        },
        formatters_by_ft = {
            css = { "prettier" },
            html = { "prettier" },
            javascript = { "prettier" },
            json = { "prettier" },
            lua = { "stylua" },
            markdown = { "prettier", "markdownlint-cli2" },
            python = { "ruff_format", "ruff_organize_imports" },
            rust = { "rustfmt" },
            typescript = { "prettier" },
            yaml = { "prettier" },
            ["_"] = default_formatters,
        },
    },
}
