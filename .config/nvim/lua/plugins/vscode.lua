return {
    "Mofiqul/vscode.nvim",
    config = function()
        require("vscode").setup({
            italic_comments = true,
            underline_links = true,
        })
        require("vscode").load() -- why?
    end,
    
    -- If colorscheme plugins are lazy loaded need to be higher prioritized (https://lazy.folke.io/spec/lazy_loading)
    lazy = false,
    priority=1000,
}