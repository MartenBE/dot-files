-- Insert mode in buffer
--
--  - Don't use fuzzy matching.
--  - Show the menu.
--  - Do not select the first match of suggestions.
--  - Do not automatically insert the first match of suggestions.

vim.o.autocomplete = true
vim.o.completeopt = "menuone,popup,noselect,noinsert"
vim.o.complete = "o,.,w,b,u"

-- In CmdLine
--

vim.o.wildoptions = "pum"
vim.o.wildmode="full:noselect"
