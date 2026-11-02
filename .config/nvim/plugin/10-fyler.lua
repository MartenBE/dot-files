vim.pack.add({ "https://github.com/A7Lavinraj/fyler.nvim" })

require("fyler").setup({
    integrations = {
        icon = "nvim_web_devicons",
    },
    views = {
        finder = {
            default_explorer = true,
        },
    },
    ui = {
        hidden_items = {
            switches = {}, -- Don't hide .-files.
        },
    },
})

vim.keymap.set("n", "-", "<cmd>Fyler<cr>", { desc = "Open file explorer" })
vim.keymap.set("n", "<leader>o", "<cmd>Fyler kind=floating<cr>", { desc = "Open file explorer (floating)" })
