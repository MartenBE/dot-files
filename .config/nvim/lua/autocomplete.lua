-- Insert mode in buffer.
--
--  - Don't use fuzzy matching.
--  - Show the menu.
--  - Do not select the first match of suggestions.
--  - Do not automatically insert the first match of suggestions.

vim.o.autocomplete = true
vim.o.completeopt = "menuone,popup,noselect,noinsert"
vim.o.complete = "o,.,w,b,u"

-- Command mode in CmdLine.

vim.o.wildmenu = true
vim.o.wildoptions = "pum"

-- First Tab (longest:full): complete as far as the longest common prefix shared
-- by all matches, and simultaneously open the wildmenu showing the candidates.
-- It does not jump straight into selecting a single match — it just fills in
-- what's unambiguous and shows you your options.
-- Second Tab and beyond (full): cycle through the full matches one at a time.
vim.o.wildmode = "longest:full,full"
