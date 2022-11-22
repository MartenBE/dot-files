
-- Make sure to set $XDG_CONFIG_HOME to ~/.config

--------------------------------------------------------------------------------
-- Flatpak ---------------------------------------------------------------------
--------------------------------------------------------------------------------

-- $ flatpak install flathub io.neovim.nvim
-- $ ln -v -s "$XDG_CONFIG_HOME/nvim" "/home/${USER}/.var/app/io.neovim.nvim/config/"
-- $ flatpak run io.neovim.nvim

--------------------------------------------------------------------------------
-- Keymaps ---------------------------------------------------------------------
--------------------------------------------------------------------------------

vim.g.mapleader = " "

-- n: works in normal mode.
-- i: works in insert mode.
-- v: works in visual and select modes.
-- x: works in visual mode.
-- s: works in select mode.
-- c: works in command-line mode.
-- o: works in operator pending mode.
-- silent: prevents displaying the sequence of keys executed

vim.api.nvim_set_keymap("n", "<leader>ev", ":edit $MYVIMRC<CR>", {}) -- Quickly edit the vim config file
vim.api.nvim_set_keymap("n", "<leader>rv", ":source $MYVIMRC<CR>", {}) -- Quickly reload the vim config file
vim.api.nvim_set_keymap("n", "<Leader>s", ":split<CR>", {}) -- Split horizontally
vim.api.nvim_set_keymap("n", "<Leader>v", ":vsplit<CR>", {}) -- Split vertically
vim.api.nvim_set_keymap("n", "<Leader><Tab>", ":bn<CR>", {}) -- Switch to next buffer
vim.api.nvim_set_keymap("n", "<Leader>tws", ":set list!<CR>", {}) -- Toggle view whitespace
vim.api.nvim_set_keymap("n", "<leader>/", "/search_disabled<CR>", {noremap = true, silent = true}) -- Removes search highlight for current search
vim.api.nvim_set_keymap("n", "<Leader>f", "gg=G", {}) -- Format buffer
vim.api.nvim_set_keymap("n", "<Leader>cw", "g<C-g>", {}) -- Count words in buffer
vim.api.nvim_set_keymap("n", "<Leader>dr", ":lua draw_horizontal_rule()<CR>", {})
vim.api.nvim_set_keymap("n", "<Tab>", ">>", {}) -- Indent
vim.api.nvim_set_keymap("n", "<S-Tab>", "<<", {}) -- Unindent
vim.api.nvim_set_keymap("i", "<S-Tab>", "<C-d>", {}) -- Unindent
vim.api.nvim_set_keymap("v", "<Tab>", ">gv", {}) -- Indent
vim.api.nvim_set_keymap("v", "<S-Tab>", "<gv", {}) -- Unindent
vim.api.nvim_set_keymap("n", "<Leader>q", "q", {noremap = true}) -- Remap recording
vim.api.nvim_set_keymap("n", "q", "<Nop>", {noremap = true}) -- Remove original recording map
vim.api.nvim_set_keymap("n", "<leader>e", ":NvimTreeToggle<CR>", {}) -- Toggle Nvim Tree plugin
vim.api.nvim_set_keymap("n", "<leader>o", ":lua occur()<CR>", {})

--------------------------------------------------------------------------------
-- Options ---------------------------------------------------------------------
--------------------------------------------------------------------------------

vim.opt.number = true -- Enable line numbers
vim.opt.cursorline = true -- Highlight cursorline
vim.opt.colorcolumn = "80,120" -- Show col for max line length
vim.opt.signcolumn = "auto:9" -- Show the sign column
vim.cmd("colorscheme martijn-vim-colorscheme") -- Set colorscheme
vim.opt.syntax = "on" -- Allow syntax highlighting
vim.opt.termguicolors = true -- If term supports ui color then enable
vim.opt.wrap = false -- Don't wrap lines
vim.opt.breakindent = true -- Every wrapped line will continue visually indented (same amount of space as the beginning of that line)
vim.opt.showbreak="↪" -- Symbol to show on the next line when text is wrapped
vim.opt.swapfile = false -- Don"t use swapfiles
vim.opt.fileencoding = "utf8" -- File encoding to use
local amount_spaces_indentation = 4
vim.opt.tabstop = amount_spaces_indentation -- Tell vim how many columns a tab counts for
vim.opt.softtabstop = amount_spaces_indentation -- control how many columns vim uses when you hit Tab in insert mode
vim.opt.shiftwidth = amount_spaces_indentation -- Control how many columns text is indented with the reindent operations
vim.opt.expandtab = true -- Hitting Tab in insert mode will produce the appropriate number of spaces
vim.opt.list = false -- Do not show whitespace characters by default
vim.opt.listchars = { -- Symbols to show instead of whitespace characters
    tab = "» ",
    space = "•",
    trail = "•",
    eol = "¶",
    nbsp = "␣",
    extends = "⟩",
    precedes = "⟨"
}
vim.opt.ignorecase = true -- Ignore case by default
vim.opt.smartcase = true -- Make search case sensitive only if it contains uppercase letters
vim.opt.splitbelow = true -- Open new split panes to bottom
vim.opt.splitright = true -- Open new split panes to right
vim.opt.clipboard:append("unnamedplus") -- To ALWAYS use the clipboard for ALL operations
vim.opt.timeoutlen = 500 -- Don"t wait a full second for mappings to be parsed (notices with Comments.nvim)
vim.opt.wildignorecase = true -- Ignore case when autocompleting vim commands
vim.opt.wildmode = "longest:full,full" -- Find longest common subsequence for vim command autocompletion and show list, autofill on second Tab

--------------------------------------------------------------------------------
-- Plugins ---------------------------------------------------------------------
--------------------------------------------------------------------------------

local packer_path = vim.fn.stdpath("config") .. "/site"

-- $ git clone --depth 1 https://github.com/wbthomason/packer.nvim ~/.config/nvim/site/pack/packer/start/packer.nvim
-- Auto install
local install_path = packer_path .. "/pack/packer/start/packer.nvim"
if vim.fn.empty(vim.fn.glob(install_path)) > 0 then
  packer_bootstrap = vim.fn.system({"git", "clone", "--depth", "1", "https://github.com/wbthomason/packer.nvim", install_path})
end

vim.opt.packpath:append(packer_path)

require("packer").startup(
    {
        function(use)
            use { "wbthomason/packer.nvim" } -- Otherwise, packer can't find itself in the list of plugins to install and tries to delete itself.
            use {"lukas-reineke/indent-blankline.nvim"}
            use {"numToStr/Comment.nvim"}
            use {
                "kyazdani42/nvim-tree.lua",
                requires = {
                  "kyazdani42/nvim-web-devicons",
                },
            }
            use {
                "nvim-lualine/lualine.nvim",
                requires = {
                    "kyazdani42/nvim-web-devicons",
                }
            }
            use { "neovim/nvim-lspconfig" }
            use { "lewis6991/gitsigns.nvim" }
        end,
        config = {
            package_root = packer_path .. "/pack",
        },
    }
)

require("indent_blankline").setup(
    {
        char_highlight_list = {
            "IndentGuide",
        },
    }
)

require("Comment").setup(
    {
        ignore = "^$",
        opleader = {
           line = "<leader>c",
           block = "<leader>b",
        },
        toggler = {
            line = "<Leader>cc",
            block = "<Leader>bc",
        },
    }
)

require("nvim-tree").setup()

require("lualine").setup()

require('gitsigns').setup()

-- require("lspconfig").setup()

--------------------------------------------------------------------------------
-- Auto commands ---------------------------------------------------------------
--------------------------------------------------------------------------------

-- Autocmd adds to the list of autocommands regardless of whether they are already present.  When your .vimrc file is sourced twice, the autocommands will appear twice.  To avoid this, define your autocommands in a group, so that you can easily clear them.

local DeleteTrailingWhitespace = vim.api.nvim_create_augroup("DeleteTrailingWhitespace", { clear = true })
vim.api.nvim_create_autocmd(
    "BufWritePre",
    {
        command = ":%s/\\s\\+$//e",
        group = DeleteTrailingWhitespace,
    }
)

local OverrideFileplugin = vim.api.nvim_create_augroup("OverrideFileplugin", { clear = true })
vim.api.nvim_create_autocmd(
    "FileType",
    {
        pattern = "yaml",
        callback = function()
            vim.opt_local.softtabstop = amount_spaces_indentation
            vim.opt_local.shiftwidth = amount_spaces_indentation
        end,
        group = OverrideFileplugin,
    }
)

--------------------------------------------------------------------------------
-- Custom functions ------------------------------------------------------------
--------------------------------------------------------------------------------

function draw_horizontal_rule(char, endcolumn)
    local row, column = unpack(vim.api.nvim_win_get_cursor(0))
    local line = vim.api.nvim_get_current_line()

    -- Determine char to draw the line with
    if not char then
        if not line or string.len(line) == 0 then
            vim.api.nvim_notify("ERROR: No char", vim.log.levels.ERROR, {})
            return
        end

        char = string.sub(line, -1)
    end

    -- Determine the end to where tp draw the line
    if not endcolumn then
        local colorcolumn = vim.opt.colorcolumn:get()
        if not next(colorcolumn) then
            vim.api.nvim_notify("ERROR: No endcolumn and no colorcolumn", vim.log.levels.ERROR, {})
            return
        end

        local i = 1
        while i <= #colorcolumn and column > tonumber(colorcolumn[i]) do
            vim.api.nvim_notify(colorcolumn[i], vim.log.levels.INFO, {})
            i = i + 1
        end

        if i > #colorcolumn then
            vim.api.nvim_notify("ERROR: Current column is greater than all colorcolumn values", vim.log.levels.ERROR, {})
            return
        end

        endcolumn = tonumber(colorcolumn[i])
        vim.api.nvim_notify("INFO: Selected " .. endcolumn .. " from colorcolumn values as endcolumn", vim.log.levels.INFO, {})
    end

    amount_char = (endcolumn - string.len(line))
    vim.api.nvim_set_current_line(line .. string.rep(char, amount_char))
end

-- https://github.com/vim-scripts/occur.vim/blob/master/plugin/occur.vim
function occur()
    local original_errorformat = vim.opt.errorformat
    vim.opt.errorformat = "%f:%l:%m"

    vim.cmd([[
        " Clear the results window
        cexpr "================= occur result ================="
        cclose

        " Log the current cursor position
        normal! H

        " Do Occur
        let expr = 'caddexpr expand("%") . ":" . line(".") . ":" . getline(".")'
        exec 'silent keepjumps g/' . @/ . '/' . expr

        " Open the results window (and restore cursor position)
        keepjumps cfirst 1
        exec "normal! \<C-o>"
        copen
    ]])

   vim.opt.errorformat = original_errorformat
end

