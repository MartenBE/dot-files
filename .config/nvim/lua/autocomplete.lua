-- Insert mode in buffer.
--
--  - Don't use fuzzy matching.
--  - Show the menu.
--  - Do not select the first match of suggestions.
--  - Do not automatically insert the first match of suggestions.

vim.o.autocomplete = true
vim.o.completeopt = "menuone,popup,noinsert"
vim.o.complete = "o,.,w,b,u"

vim.keymap.set("i", "<Tab>", function()
    return vim.fn.pumvisible() == 1 and "<C-e><CR>" or "<Tab>"
end, { expr = true, desc = "Dismiss completion, else insert Tab" })

vim.keymap.set("i", "<CR>", function()
    return vim.fn.pumvisible() == 1 and "<C-e><CR>" or "<CR>"
end, { expr = true, desc = "Dismiss completion, then newline" })

-- Command mode in CmdLine.

vim.o.wildmenu = true
vim.o.wildoptions = "pum"

-- First Tab (longest:full): complete as far as the longest common prefix shared
-- by all matches, and simultaneously open the wildmenu showing the candidates.
-- It does not jump straight into selecting a single match — it just fills in
-- what's unambiguous and shows you your options.
-- Second Tab and beyond (full): cycle through the full matches one at a time.
vim.o.wildmode = "longest:full,full"
