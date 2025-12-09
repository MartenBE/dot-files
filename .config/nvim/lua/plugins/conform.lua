return {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    keys = {
        {
            "gq",
            function()
                require("conform").format({
                    async = true,
                })
            end,
            mode = "",
            desc = "Format buffer",
        },
    },
    opts = {
        default_format_opts = {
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
            ["_"] = { "trim_whitespace", "trim_newlines", "indent_buffer" },
        },
        formatters = {
            -- Custom formatter to auto indent buffer.
            -- https://github.com/stevearc/conform.nvim/issues/255
            indent_buffer = {
                format = function(_, ctx, _, callback)
                    -- save cursor position in ` mark -> indent -> restore cursor position
                    if ctx.range == nil then
                        -- no range, use whole buffer
                        vim.cmd.normal({ "m`gg=G``", bang = true })
                    else
                        -- use range
                        vim.cmd.normal({ "m`=``", bang = true })
                    end
                    callback()
                end,
            },
        },
    },
}
