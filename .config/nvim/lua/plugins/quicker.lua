return {
    "stevearc/quicker.nvim",
    event = "FileType qf",
    opts = {
        -- Necessary to load the plugin: https://lazy.folke.io/developers
    },
    keys = {
        { "<leader>q", "<cmd>lua require('quicker').toggle()<CR>", desc = "Toggle quickfix" },
        { "<leader>l", "<cmd>lua require('quicker').toggle({ loclist = true })<CR>", desc = "Toggle location list" },
    },
}
