vim.pack.add({ "https://github.com/zbirenbaum/copilot.lua" })

-- Once copilot is running, run :Copilot auth to start the authentication process.
require("copilot").setup({})

vim.pack.add({ "https://github.com/folke/sidekick.nvim" })

require("sidekick").setup({})

local copilot_nes_key = "<Tab>"

vim.keymap.set("n", copilot_nes_key, function()
    -- if there is a next edit, jump to it, otherwise apply it if any
    if not require("sidekick").nes_jump_or_apply() then
        return copilot_nes_key -- fallback to normal tab
    end
end, { expr = true, desc = "Goto/Apply Next Edit Suggestion" })
