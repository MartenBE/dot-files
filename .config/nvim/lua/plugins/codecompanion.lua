return {
    "olimorris/codecompanion.nvim",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-treesitter/nvim-treesitter",
        {
            "MeanderingProgrammer/render-markdown.nvim",
            ft = { "markdown", "codecompanion" },
        },
        -- For oauth
        --     Copilot setup
        --     Copilot disable
        "github/copilot.vim",
    },
    opts = {
        -- https://platform.openai.com/api-keys
        strategies = {
            chat = {
                adapter = "copilot",
            },
            inline = {
                adapter = "copilot",
            },
            agent = {
                adapter = "copilot",
            },
        },
    },
}
