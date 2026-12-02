vim.pack.add({ "https://github.com/A7Lavinraj/fyler.nvim" })

require("fyler").setup({
    integrations = {
        icon = "nvim_web_devicons",
    },
    kind_presets = {
        split_left_most = { width = "10%" },
    },
    ui = {
        hidden_items = {
            switches = {}, -- Don't hide .-files.
        },
    },
})

vim.keymap.set("n", "-", "<cmd>Fyler<cr>", { desc = "Open file explorer" })
vim.keymap.set("n", "<leader>-", "<cmd>Fyler kind=floating<cr>", { desc = "Open file explorer (floating)" })
vim.keymap.set("n", "<leader>tt", function()
    require("fyler").toggle({ kind = "split_left_most" })
end)
