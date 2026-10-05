-- Insert mode in buffer.
--
--  - Don't use fuzzy matching.
--  - Show the menu.
--  - Do not select the first match of suggestions.
--  - Do not automatically insert the first match of suggestions.

vim.o.autocomplete = true
vim.o.completeopt = "menuone,popup,noinsert"
vim.o.complete = "o,.,w,b,u"

-- TODO: Add a keymap to dismiss the completion menu and insert a newline when pressing <CR> in insert mode.
-- Is this working correctly?
vim.keymap.set("i", "<CR>", function()
    return vim.fn.pumvisible() == 1 and "<C-e><CR>" or "<CR>"
end, { expr = true, desc = "Dismiss completion, then newline" })

-- Command mode in CmdLine.

vim.o.wildmenu = true
vim.o.wildoptions = "pum"
vim.o.wildmode = "noselect:lastused,full"

vim.api.nvim_create_autocmd("CmdlineChanged", {
  pattern = { ":", "/", "?" },
  callback = function() vim.fn.wildtrigger() end,
})
