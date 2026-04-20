-- For consistency:
--  - Don't use fuzzy matching.
--  - Show the menu.
--  - Do not select the first match of suggestions.
--  - Do not automatically insert the first match of suggestions.

-- Insert mode in buffer

vim.o.autocomplete = true
vim.o.completeopt = "menuone,popup,noselect,noinsert"
vim.o.complete = "o,.,w,b,u"

-- In CmdLine

vim.o.wildchar = 0 -- Disable Tab as completion char.
vim.o.wildignorecase = true
vim.o.wildmode = "full:noselect"
vim.o.wildoptions = "pum"

vim.api.nvim_create_autocmd("CmdlineChanged", {
    pattern = { ":", "/", "?" },
    callback = function()
        vim.fn.wildtrigger()
    end,
})
