return {
    "nvim-treesitter/nvim-treesitter",
    lazy = false,
    branch = "main", -- Use 'main' branch to get latest updates as 'master' is deprecated
    build = ":TSUpdate",
    config = function() -- `opts = {}` doesn't work, see https://github.com/folke/lazy.nvim/issues/1917
        local ts = require("nvim-treesitter")

        ts.install({ "all" })

        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("EnableTreesitter", { clear = true }),
            desc = "Try to enable treesitter",
            pattern = "*",
            callback = function()
                local ft = vim.bo.filetype
                local excluded = {
                    checkhealth = true,
                    ["dap-repl"] = true,
                    dapui_breakpoints = true,
                    dapui_console = true,
                    dapui_hover = true,
                    dapui_watches = true,
                    dapui_scopes = true,
                    dapui_stacks = true,
                    fidget = true,
                    fyler = true,
                    Fyler = true,
                    fzflua_backdrop = true,
                    fzf = true,
                    help = true,
                    lazy_backdrop = true,
                    lazy = true,
                    man = true,
                    qf = true,
                    text = true,
                }

                if excluded[ft] then
                    return
                end

                local ok, err = pcall(function()
                    vim.treesitter.start()
                    vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
                    vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                end)

                if ok then
                    vim.notify("Tree-sitter enabled for " .. ft, vim.log.levels.INFO)
                else
                    vim.notify("Tree-sitter not available for " .. ft, vim.log.levels.WARN)
                end
            end,
        })
    end,
}
