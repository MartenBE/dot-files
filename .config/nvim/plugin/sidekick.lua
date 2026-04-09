vim.pack.add({ "https://github.com/folke/sidekick.nvim" })

vim.keymap.set("n", "<tab>", function()
    -- if there is a next edit, jump to it, otherwise apply it if any
    if not require("sidekick").nes_jump_or_apply() then
        return "<Tab>" -- fallback to normal tab
    end
end, { expr = true, desc = "Goto/Apply Next Edit Suggestion" })
