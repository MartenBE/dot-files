return {
    "Mofiqul/vscode.nvim",
    lazy = false,
    config = function()
        require("vscode").setup({
            italic_comments = true,
            underline_links = true,
        })
        require("vscode").load()
    end,
}