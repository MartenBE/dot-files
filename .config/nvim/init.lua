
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
vim.g.maplocalleader = " "

-- n: works in normal mode.
-- i: works in insert mode.
-- v: works in visual and select modes.
-- x: works in visual mode.
-- s: works in select mode.
-- c: works in command-line mode.
-- o: works in operator pending mode.
-- silent: prevents displaying the sequence of keys executed

vim.api.nvim_set_keymap("n", "<leader>ev", "<cmd>edit $MYVIMRC<cr>", {}) -- Quickly edit the vim config file
vim.api.nvim_set_keymap("n", "<leader>rv", "<cmd>source $MYVIMRC<cr>", {}) -- Quickly reload the vim config file
vim.api.nvim_set_keymap("n", "<Leader>s", "<cmd>split<cr>", {}) -- Split horizontally
vim.api.nvim_set_keymap("n", "<Leader>v", "<cmd>vsplit<cr>", {}) -- Split vertically
vim.api.nvim_set_keymap("n", "<Leader><Tab>", "<cmd>bn<cr>", {}) -- Switch to next buffer
vim.api.nvim_set_keymap("n", "<Leader>ws", "<cmd>set list!<cr>", {}) -- Toggle view whitespace
vim.api.nvim_set_keymap("n", "<leader>ww", "<cmd>set wrap!<cr>", {}) -- Toggle word wrap
vim.api.nvim_set_keymap("n", "<leader>/", "/search_disabled<cr>", {noremap = true, silent = true}) -- Removes search highlight for current search
vim.api.nvim_set_keymap("n", "<Leader>in", "gg=G", {}) -- Simply indent the buffer
vim.api.nvim_set_keymap("n", "<Leader>cw", "g<C-g>", {}) -- Count words in buffer
vim.api.nvim_set_keymap("n", "<Leader>dr", "<cmd>lua draw_horizontal_rule()<cr>", {})
vim.api.nvim_set_keymap("n", "<Tab>", ">>", {}) -- Indent
vim.api.nvim_set_keymap("n", "<S-Tab>", "<<", {}) -- Unindent
vim.api.nvim_set_keymap("i", "<S-Tab>", "<C-d>", {}) -- Unindent
vim.api.nvim_set_keymap("v", "<Tab>", ">gv", {}) -- Indent
vim.api.nvim_set_keymap("v", "<S-Tab>", "<gv", {}) -- Unindent
vim.api.nvim_set_keymap("n", "<Leader>q", "q", {noremap = true}) -- Remap recording
vim.api.nvim_set_keymap("n", "q", "<Nop>", {noremap = true}) -- Remove original recording map
vim.api.nvim_set_keymap("n", "<leader>e", "<cmd>NvimTreeToggle<cr>", {}) -- Toggle Nvim Tree plugin
vim.api.nvim_set_keymap("n", "<leader>o", "<cmd>lua occur()<cr>", {})
vim.api.nvim_set_keymap("n", "<leader>sv", "<cmd>ScrollViewToggle<cr>", {}) -- Toggle Nvim ScrollView plugin

--------------------------------------------------------------------------------
-- Options ---------------------------------------------------------------------
--------------------------------------------------------------------------------

vim.opt.mouse = nil -- Disable mouse
vim.opt.number = true -- Enable line numbers
vim.opt.cursorline = true -- Highlight cursorline
vim.opt.colorcolumn = "81,121" -- Show col for max line length
vim.opt.signcolumn = "auto:9" -- Show the sign column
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
vim.opt.listchars = {
    tab = "» ",
    space = "•",
    trail = "•",
    eol = "¶",
    nbsp = "␣",
    extends = "⟩",
    precedes = "⟨"
} -- Symbols to show instead of whitespace characters
vim.opt.ignorecase = true -- Ignore case by default
vim.opt.smartcase = true -- Make search case sensitive only if it contains uppercase letters
vim.opt.splitbelow = true -- Open new split panes to bottom
vim.opt.splitright = true -- Open new split panes to right
vim.opt.clipboard = "unnamedplus" -- Sync clipboard between OS and Neovim
vim.opt.timeoutlen = 500 -- Don"t wait a full second for mappings to be parsed (notices with Comments.nvim)
vim.opt.wildignorecase = true -- Ignore case when autocompleting vim commands
vim.opt.wildmode = "longest:full,full" -- Find longest common subsequence for vim command autocompletion and show list, autofill on second Tab
vim.o.completeopt = "menuone,noselect" -- Set completeopt to have a better completion experience
-- vim.opt.relativenumber = true -- Enable relative linenumbers
-- vim.opt.statuscolumn = "%s %l %r " -- Display signs, linenumbers and relative linenumbers in the gutter
vim.opt.autoread = true -- Automatically reload files when changed outside of vim

local indent_char = "│"

--------------------------------------------------------------------------------
-- Plugins ---------------------------------------------------------------------
--------------------------------------------------------------------------------

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable", -- latest stable release
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    {
        "numToStr/Comment.nvim",
        opts = {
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
    },
    {
        "nvim-tree/nvim-tree.lua",
        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },
    },
    {
        "nvim-lualine/lualine.nvim",
        dependencies = {
            "nvim-tree/nvim-web-devicons",
        }
    },
    { "neovim/nvim-lspconfig" },
    { "lewis6991/gitsigns.nvim" },
    { "gpanders/editorconfig.nvim" },
    {
        "lukas-reineke/virt-column.nvim",
        opts = {
            char = indent_char,
        }
    },
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            "hrsh7th/cmp-buffer",
            "hrsh7th/cmp-path",
            "hrsh7th/cmp-cmdline",
            "hrsh7th/cmp-nvim-lsp",
            "L3MON4D3/LuaSnip",
            "saadparwaiz1/cmp_luasnip",
        },
    },
    {
        "nvim-treesitter/nvim-treesitter",
        build = ":TSUpdate",
        dependencies = {
            "Mofiqul/vscode.nvim",
            "tomasiser/vim-code-dark",
            "windwp/nvim-ts-autotag",
        },
    },
    {
        "dstein64/nvim-scrollview",
    },
    {
        "lukas-reineke/indent-blankline.nvim",
        main = "ibl"
    },
    { "github/copilot.vim" },
    {
        "stevearc/conform.nvim",
        keys = {
            {
                "<leader>f",
                function()
                    require("conform").format({
                        async = true,
                        lsp_format = "fallback"
                    })
                end,
                mode = "",
                desc = "Format buffer",
            },
        },
        opts = {
            formatters_by_ft = {
                javascript = { "prettier" },
                typescript = { "prettier" },
                css = { "prettier" },
                html = { "prettier" },
                json = { "prettier" },
                yaml = { "prettier" },
                markdown = { "prettier" },
                python = { "isort", "black" },
                ["_"] = { "trim_whitespace", "trim_newlines", "indent_buffer" },
            },
            formatters = {
                -- Custom formatter to auto indent buffer.
                -- https://github.com/stevearc/conform.nvim/issues/255
                indent_buffer = {
                    format = function(_, ctx, _, callback)
                        -- save cursor position in ` mark -> indent -> restore cursor position
                        if ctx.range == nil then
                            -- no range, use whole buffer
                            vim.cmd.normal({ "m`gg=G``", bang = true })
                        else
                            -- use range
                            vim.cmd.normal({ "m`=``", bang = true })
                        end
                        callback()
                    end,
                },
            },
        },
    },
    {
        "ibhagwan/fzf-lua",
        dependencies = { "nvim-tree/nvim-web-devicons" },
    }
}, {})

local cmp = require("cmp")
cmp.setup({
    snippet = {
        -- REQUIRED - you must specify a snippet engine
        expand = function(args)
            require("luasnip").lsp_expand(args.body)
        end,
    },
    mapping = cmp.mapping.preset.insert {
        ["<C-n>"] = cmp.mapping.select_next_item(),
        ["<C-p>"] = cmp.mapping.select_prev_item(),
        ["<C-d>"] = cmp.mapping.scroll_docs(-4),
        ["<C-f>"] = cmp.mapping.scroll_docs(4),
        ["<C-Space>"] = cmp.mapping.complete {},
        ["<CR>"] = cmp.mapping.confirm {
            behavior = cmp.ConfirmBehavior.Replace,
            select = true,
        },
        -- ["<Tab>"] = cmp.mapping(function(fallback)
        --     if cmp.visible() then
        --         cmp.select_next_item()
        --     elseif luasnip.expand_or_locally_jumpable() then
        --         luasnip.expand_or_jump()
        --     else
        --         fallback()
        --     end
        -- end, { "i", "s" }),
        -- ["<S-Tab>"] = cmp.mapping(function(fallback)
        --     if cmp.visible() then
        --         cmp.select_prev_item()
        --     elseif luasnip.locally_jumpable(-1) then
        --         luasnip.jump(-1)
        --     else
        --         fallback()
        --     end
        -- end, { "i", "s" }),
    },
    sources = cmp.config.sources({
        { name = "nvim_lsp" },
        { name = "path" },
        { name = "luasnip" },
        { name = "buffer" },
    })
})

require("nvim-treesitter.configs").setup {
    ensure_installed = "all",
    auto_install = false,

    highlight = {
        enable = true
    },
    indent = {
        enable = true
    },
    autotag = {
        enable = true, -- https://github.com/windwp/nvim-ts-autotag
    }
}

-- local c = require("vscode.colors").get_colors()
require("vscode").setup({
    italic_comments = true,
    underline_links = true,
})
require("vscode").load() -- why?

require('lualine').setup {
  sections = {
    lualine_a = {
      {
        'buffers',
      }
    }
  }
}


-- Must come **after** the vscode colorscheme!
-- https://github.com/lukas-reineke/indent-blankline.nvim/issues/725
-- https://github.com/Mofiqul/vscode.nvim/issues/152
require("ibl").setup({
    indent = {
        char = indent_char,
        highlight = { "IndentBlanklineChar" }
    },
    scope = {
        highlight = { "IndentBlanklineContextChar" }
    }
})

require("fzf-lua").setup({
    "fzf-vim"
})

--------------------------------------------------------------------------------
-- Auto commands ---------------------------------------------------------------
--------------------------------------------------------------------------------

-- Autocmd adds to the list of autocommands regardless of whether they are already present.  When your .vimrc file is sourced twice, the autocommands will appear twice.  To avoid this, define your autocommands in a group, so that you can easily clear them.

local DeleteTrailingWhitespace = vim.api.nvim_create_augroup("DeleteTrailingWhitespace", { clear = true })
vim.api.nvim_create_autocmd(
    "BufWritePre",
    {
        command = ":%s/\\s\\+$//e", -- TODO: use <cmd> and <cr>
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

-- Triger `autoread` when files changes on disk
-- https://unix.stackexchange.com/questions/149209/refresh-changed-content-of-file-opened-in-vim/383044#383044
-- https://vi.stackexchange.com/questions/13692/prevent-focusgained-autocmd-running-in-command-line-editing-mode
vim.api.nvim_create_autocmd({"FocusGained", "BufEnter", "CursorHold", "CursorHoldI"}, {
    pattern = "*",
    command = "if mode() !~ '\v(c|r.?|!|t)' && getcmdwintype() == '' | checktime | endif",
})

-- Notification after file change
-- https://vi.stackexchange.com/questions/13091/autocmd-event-for-autoread
vim.api.nvim_create_autocmd({"FileChangedShellPost"}, {
    pattern = "*",
    command = "echohl WarningMsg | echo 'File changed on disk at ' .. strftime('%Y-%m-%d %H:%M:%S') .. '. Buffer reloaded.' | echohl None",
})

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

    -- Determine the end to where to draw the line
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

function occur()
    local regexp = vim.fn.input("List lines matching regexp: ")

    -- Clear the quickfix list before populating it
    vim.fn.setqflist({}, "r")

    -- Search the buffer and populate the quickfix list manually
    local line_num = 1
    local bufnr = vim.api.nvim_get_current_buf()
    for _, line in ipairs(vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)) do
        if line:match(regexp) then
            vim.fn.setqflist({{ bufnr = bufnr, lnum = line_num, text = line }}, "a")
        end
        line_num = line_num + 1
    end

    -- Open the quickfix list
    vim.cmd("copen")
end
