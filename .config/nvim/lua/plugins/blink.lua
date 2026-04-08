return {
    "saghen/blink.cmp",
    dependencies = "rafamadriz/friendly-snippets",
    version = "1.*",
    opts = {
        keymap = { preset = "default" },
        appearance = {
            use_nvim_cmp_as_default = true,
            nerd_font_variant = "mono",
            kind_icons = {
                Class = "󱡠",
                Color = "󰏘",
                Constant = "󰏿",
                Constructor = "󰒓",
                Enum = "󰉹",
                EnumMember = "󰉹",
                Event = "󱐋",
                Field = "󰜢",
                File = "󰈔",
                Folder = "󰉋",
                Function = "󰊕",
                Interface = "󱡠",
                Keyword = "",
                Method = "󰊕",
                Module = "󰅩",
                Operator = "",
                Property = "󰖷",
                Reference = "󰬲",
                Snippet = "󰤀",
                Struct = "󱡠",
                Text = "󰊄",
                TypeParameter = "",
                Unit = "󰡏",
                Value = "󰎠",
                Variable = "󰫧",
            },
        },
        completion = {
            documentation = {
                auto_show = true,
                auto_show_delay_ms = 500,
            },
        },
        -- Experimental: https://cmp.saghen.dev/configuration/signature.html
        signature = {
            enabled = true,
        },
        sources = {
            default = { "lsp", "path", "snippets", "buffer" },
        },
    },
}
