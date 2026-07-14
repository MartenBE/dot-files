vim.pack.add({ "https://github.com/catgoose/nvim-colorizer.lua" })

require("colorizer").setup({
    options = {
        parsers = {
            hex = {
                rrggbbaa = true,
                hash_aarrggbb = true,
                aarrggbb = true,
            },
            rgb = {
                enable = true,
            },
            hsl = {
                enable = true,
            },
            oklch = {
                enable = true,
            },
            hwb = {
                enable = true,
            },
            lab = {
                enable = true,
            },
            lch = {
                enable = true,
            },
            css_color = {
                enable = true,
            },
            tailwind = {
                enable = true,
            },
            sass = {
                enable = true,
            },
            xterm = {
                enable = true,
            },
            xcolor = {
                enable = true,
            },
            hsluv = {
                enable = true,
            },
            css_var_rgb = {
                enable = true,
            },
            css_var = {
                enable = true,
            },
            ls_colors = {
                enable = true,
            },
        },
    },
})
