local amount_spaces_indentation = 4
local default_border = "rounded"

vim.o.autoread = true -- Automatically reload files when changed outside of vim
vim.o.background = "dark" -- Set dark theme
vim.o.breakindent = true -- Every wrapped line will continue visually indented (same amount of space as the beginning of that line)
vim.o.colorcolumn = "80,120" -- Show col for max line length
vim.o.confirm = true -- Display confirm dialog when using :q on unsaved files
vim.o.cursorline = true -- Highlight cursorline
vim.o.expandtab = true -- Hitting Tab in insert mode will produce the appropriate number of spaces
vim.o.fileencoding = "utf8" -- File encoding to use
vim.o.ignorecase = true -- Ignore case by default
vim.o.inccommand = "split" -- Show live preview of substitution
vim.o.list = false -- Do not show whitespace characters by default
vim.o.mouse = nil -- Disable mouse
vim.o.number = true -- Enable line numbers
vim.o.nrformats = "blank,hex,bin" -- Better incrementing/decrementing of dec/hex/bin numbers with Ctrl-a/Ctrl-x
vim.o.pumborder = default_border -- Default border style of popup windows
vim.o.scrolloff = 4 -- Lines of context above/under while scrolling
vim.o.shiftwidth = amount_spaces_indentation -- Control how many columns text is indented with the reindent operations
vim.o.showbreak = "↪" -- Symbol to show on the next line when text is wrapped
vim.o.sidescrolloff = 8 -- Columns of context left/right while scrolling
vim.o.signcolumn = "auto:9" -- Show the sign column
-- vim.o.signcolumn = "auto:3" -- Only show signcolumn when there are signs and use a max width
vim.o.smartcase = true -- Make search case sensitive only if it contains uppercase letters
vim.o.softtabstop = amount_spaces_indentation -- control how many columns vim uses when you hit Tab in insert mode
vim.o.spell = true
vim.o.spelllang = "en_us,nl"
vim.o.splitbelow = true -- Open new split panes to bottom
vim.o.splitright = true -- Open new split panes to right
vim.o.swapfile = false -- Don"t use swapfiles
vim.o.syntax = "on" -- Allow syntax highlighting
vim.o.tabstop = amount_spaces_indentation -- Tell vim how many columns a tab counts for
vim.o.termguicolors = true -- If term supports true color then enable
vim.o.timeoutlen = 500 -- Don"t wait a full second for mappings to be parsed (notices with Comments.nvim)
vim.o.wildignorecase = true -- Ignore case when autocompleting vim commands
vim.o.wildmode = "longest:full,full" -- Find longest common subsequence for vim command autocompletion and show list, autofill on second Tab
vim.o.winborder = default_border -- Default border style of floating windows
vim.o.wrap = false -- Don't wrap lines

vim.opt.fillchars = {
    diff = "╱", -- Don't use `-------------...` to display lines deleted in local compared to remote in git diff. Note: this is not a regular slash!
}
vim.opt.listchars = { -- TODO: Change to `vim.o.listchars` when https://github.com/neovim/neovim/issues/20107
    tab = "» ",
    lead = "•",
    space = "•",
    trail = "•",
    eol = "↲",
    nbsp = "␣",
    extends = "⟩",
    precedes = "⟨",
} -- Symbols to show instead of whitespace characters

if vim.fn.executable("rg") then
    vim.o.grepprg = "rg --vimgrep --hidden --smart-case" -- Use ripgrep for grepping
    vim.o.grepformat = "%f:%l:%c:%m" -- Ripgrep format: file:line:column:message
end
