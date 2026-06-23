vim.api.nvim_create_autocmd("OptionSet", {
    pattern = "background",
    callback = function()
        require("vscode").load(vim.o.background)
    end,
})
