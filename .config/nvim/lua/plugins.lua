local indent_char = "│"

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
    },
    { -- Useful plugin to show you pending keybinds.
        'folke/which-key.nvim',
        event = 'VimEnter', -- Sets the loading event to 'VimEnter'
        opts = {
            icons = {
                -- set icon mappings to true if you have a Nerd Font
                mappings = vim.g.have_nerd_font,
                -- If you are using a Nerd Font: set icons.keys to an empty table which will use the
                -- default whick-key.nvim defined Nerd Font icons, otherwise define a string table
                keys = vim.g.have_nerd_font and {} or {
                    Up = '<Up> ',
                    Down = '<Down> ',
                    Left = '<Left> ',
                    Right = '<Right> ',
                    C = '<C-…> ',
                    M = '<M-…> ',
                    D = '<D-…> ',
                    S = '<S-…> ',
                    CR = '<CR> ',
                    Esc = '<Esc> ',
                    ScrollWheelDown = '<ScrollWheelDown> ',
                    ScrollWheelUp = '<ScrollWheelUp> ',
                    NL = '<NL> ',
                    BS = '<BS> ',
                    Space = '<Space> ',
                    Tab = '<Tab> ',
                    F1 = '<F1>',
                    F2 = '<F2>',
                    F3 = '<F3>',
                    F4 = '<F4>',
                    F5 = '<F5>',
                    F6 = '<F6>',
                    F7 = '<F7>',
                    F8 = '<F8>',
                    F9 = '<F9>',
                    F10 = '<F10>',
                    F11 = '<F11>',
                    F12 = '<F12>',
                },
            },

            -- Document existing key chains
            spec = {
                { '<leader>c', group = '[C]ode', mode = { 'n', 'x' } },
                { '<leader>d', group = '[D]ocument' },
                { '<leader>r', group = '[R]ename' },
                { '<leader>s', group = '[S]earch' },
                { '<leader>w', group = '[W]orkspace' },
                { '<leader>t', group = '[T]oggle' },
                { '<leader>h', group = 'Git [H]unk', mode = { 'n', 'v' } },
            },
        },
    },
    {
        'akinsho/bufferline.nvim',
        version = "*",
        dependencies = 'nvim-tree/nvim-web-devicons',
    },
    {
        'windwp/nvim-autopairs',
        event = "InsertEnter",
        config = true,
        opts = {
            check_ts = true,
        },
        -- use opts = {} for passing setup options
    },
    { "nvim-ts-autotag" },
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
    },
    sources = cmp.config.sources({
        { name = "nvim_lsp" },
        { name = "path" },
        { name = "luasnip" },
        { name = "buffer" },
    })
})

-- If you want to insert `(` after selecting a function or method item
local cmp_autopairs = require('nvim-autopairs.completion.cmp')
cmp.event:on(
    'confirm_done',
    cmp_autopairs.on_confirm_done()
)

require("nvim-ts-autotag").setup({})

require("nvim-treesitter.configs").setup({
    ensure_installed = "all",
    auto_install = false,

    highlight = {
        enable = true
    },
    indent = {
        enable = true
    },
})

-- Must come **before** the colorscheme!
-- Based on https://github.com/Mofiqul/vscode.nvim?tab=readme-ov-file#-usage
require("bufferline").setup({
    options = {
        always_show_bufferline = false,
        buffer_close_icon = "",
        close_icon = "",
        diagnostics = "nvim_lsp",
        left_trunc_marker = "",
        modified_icon = "●",
        right_trunc_marker = "",
    },
    highlights = {
        fill = {
            fg = { attribute = "fg", highlight = "Normal" },
            bg = { attribute = "bg", highlight = "StatusLineNC" },
        },
        background = {
            fg = { attribute = "fg", highlight = "Normal" },
            bg = { attribute = "bg", highlight = "StatusLine" },
        },
        buffer_visible = {
            fg = { attribute = "fg", highlight = "Normal" },
            bg = { attribute = "bg", highlight = "Normal" },
        },
        buffer_selected = {
            fg = { attribute = "fg", highlight = "Normal" },
            bg = { attribute = "bg", highlight = "Normal" },
        },
        separator = {
            fg = { attribute = "bg", highlight = "Normal" },
            bg = { attribute = "bg", highlight = "StatusLine" },
        },
        separator_selected = {
            fg = { attribute = "fg", highlight = "Special" },
            bg = { attribute = "bg", highlight = "Normal" },
        },
        separator_visible = {
            fg = { attribute = "fg", highlight = "Normal" },
            bg = { attribute = "bg", highlight = "StatusLineNC" },
        },
        close_button = {
            fg = { attribute = "fg", highlight = "Normal" },
            bg = { attribute = "bg", highlight = "StatusLine" },
        },
        close_button_selected = {
            fg = { attribute = "fg", highlight = "Normal" },
            bg = { attribute = "bg", highlight = "Normal" },
        },
        close_button_visible = {
            fg = { attribute = "fg", highlight = "Normal" },
            bg = { attribute = "bg", highlight = "Normal" },
        },
    },
})

require("vscode").setup({
    italic_comments = true,
    underline_links = true,
})
require("vscode").load() -- why?

require("lualine").setup({
    options= {
        theme = "vscode",
    },
    sections = {
        lualine_a = {
            {"mode"}
        },
        lualine_b = {
            {"branch"},
            {"diff"},
            {"diagnostics"},
        },
        lualine_c = {
            {
                "filename",
                newfile_status = true,
                symbols = {
                    modified = '●',
                    readonly = '🔒',
                    unnamed = '[No Name]',
                    newfile = '[New]',
                },
            },
        },
        lualine_x = {
            {
                "encoding",
                show_bomb = true,
            },
            {"fileformat"},
            {"filetype"},
        },
        lualine_y = {
            {"progress"},
        },
        lualine_z = {
            {"location"},
        },
    },
})

-- Must come **after** the colorscheme!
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

vim.g.copilot_no_tab_map = true
vim.api.nvim_set_keymap("i", "<leader>g", "copilot#Accept()", {expr=true, silent=true})
