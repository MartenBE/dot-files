vim.pack.add({ "https://github.com/stevearc/conform.nvim" })

local default_formatters = {
    "trim_whitespace",
    "trim_newlines",
}

require("conform").setup({
    default_format_opts = {
        -- never: never use the LSP for formatting (default).
        -- fallback: LSP formatting is used when no other formatters are available.
        -- prefer: use only LSP formatting when available.default_formatter_set
        -- first: LSP formatting is used when available and then other formatters.
        -- last: other formatters are used then LSP formatting when available.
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

        -- Always run cleanup formatters.
        ["_"] = default_formatters,
    },
})

function format_using_conform()
    local conform = require("conform")
    local bufnr = vim.api.nvim_get_current_buf()

    local formatters, lsp = conform.list_formatters_to_run(bufnr)
    local formatter_names = vim.tbl_map(function(fmt)
        return fmt.name
    end, formatters)

    local has_formatters = #formatters > 0
    local has_default_formatters = #vim.tbl_filter(function(name)
        return vim.tbl_contains(default_formatters, name)
    end, formatter_names) > 0
    local has_non_default_formatters = #vim.tbl_filter(function(name)
        return not vim.tbl_contains(default_formatters, name)
    end, formatter_names) > 0

    local lsp_formatters = vim.tbl_filter(function(client)
        return client:supports_method("textDocument/formatting")
    end, vim.lsp.get_clients({ bufnr = bufnr }))
    local has_lsp_formatter = #lsp_formatters > 0
    local lsp_names = vim.tbl_map(function(client)
        return client.name
    end, lsp_formatters)

    -- vim.notify("Formatters: " .. vim.inspect(formatter_names) .. " , lsp=" .. tostring(lsp), vim.log.levels.DEBUG)

    -- If only default cleanup formatters exist, prefer LSP formatting when available.

    if lsp or (has_lsp_formatter and not has_non_default_formatters) then
        conform.format({
            bufnr = bufnr,
            async = false,
            lsp_format = "prefer",
        })

        vim.notify("Formatted by LSP using " .. table.concat(lsp_names) .. ".", vim.log.levels.INFO)
        return
    end

    -- Run conform formatters.

    if has_formatters then
        conform.format({
            bufnr = bufnr,
            async = false,
        })

        if has_non_default_formatters then
            vim.notify("Formatted by conform using " .. table.concat(formatter_names, ", ") .. ".", vim.log.levels.INFO)
            return
        end
    end

    -- Fallback indent formatting.

    local view = vim.fn.winsaveview()
    vim.cmd("silent! keepjumps normal! gg=G")
    vim.fn.winrestview(view)

    if has_default_formatters then
        vim.notify(
            "Formatted by conform using " .. table.concat(formatter_names, ", ") .. ", then by indentexpr.",
            vim.log.levels.INFO
        )
        return
    end

    vim.notify("Formatted by indentexpr.", vim.log.levels.INFO)
end

vim.keymap.set({ "n", "x" }, "gq", format_using_conform, {
    desc = "Format buffer",
})
