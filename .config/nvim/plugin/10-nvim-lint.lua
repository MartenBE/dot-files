vim.pack.add({ "https://github.com/mfussenegger/nvim-lint" })

local lint = require("lint")

lint.linters_by_ft = {
    yaml = { "yamllint" },
    markdown = { "markdownlint" },
    sh = { "shellcheck" },
    python = { "ruff" },
}

lint.linters.markdownlint.args = {
    "--stdin",
    "--disable",
    "MD013", -- Line length
    "MD034", -- No bare URLs
}

vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
    group = vim.api.nvim_create_augroup("Lint", { clear = true }),
    callback = function()
        lint.try_lint()
    end,
})
