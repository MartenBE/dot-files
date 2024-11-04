require("lazy").setup({
    require("plugins/vscode"), -- This must be first
    require("plugins/bufferline"),
    require("plugins/comment"),
    require("plugins/conform"),
    require("plugins/copilot"),
    require("plugins/editorconfig"),
    require("plugins/fzf-lua"),
    require("plugins/gitsigns"),
    require("plugins/indent-blankline"),
    require("plugins/lualine"),
    require("plugins/neo-tree"),
    require("plugins/nvim-autopairs"),
    require("plugins/nvim-cmp"),
    require("plugins/nvim-lspconfig"),
    require("plugins/nvim-scrollview"),
    require("plugins/nvim-treesitter"),
    require("plugins/nvim-ts-autotag"),
    require("plugins/virt-column"),
}, {})

require("vscode").setup({
    italic_comments = true,
    underline_links = true,
})
require("vscode").load() -- why?
