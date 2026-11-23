-- vscode.nvim colors are accessible at: ~/.local/share/nvim/site/pack/core/opt/vscode.nvim/lua/vscode/colors.lua

local function blend(color, bg, alpha)
    local function hex_to_rgb(hex)
        return tonumber(hex:sub(2, 3), 16), tonumber(hex:sub(4, 5), 16), tonumber(hex:sub(6, 7), 16)
    end

    local function rgb_to_hex(r, g, b)
        return string.format("#%02X%02X%02X", r, g, b)
    end

    local r1, g1, b1 = hex_to_rgb(color)
    local r2, g2, b2 = hex_to_rgb(bg)
    local r = math.floor(r1 * alpha + r2 * (1 - alpha))
    local g = math.floor(g1 * alpha + g2 * (1 - alpha))
    local b = math.floor(b1 * alpha + b2 * (1 - alpha))

    return rgb_to_hex(r, g, b)
end

local function set_global_color_theme()
    local c = require("vscode.colors").get_colors()

    if vim.o.background == "dark" then
        require("vscode").load("dark")

        -- vim.api.nvim_set_hl(0, "CursorLine", { bg = c.vscLeftDark })
        -- vim.api.nvim_set_hl(0, "DiffDelete", { fg = c.vscGray, bg = c.vscDiffRedDark })
        -- vim.api.nvim_set_hl(0, "Pmenu", { bg = c.vscLeftDark })
        vim.api.nvim_set_hl(0, "NonAscii", { bg = blend("#ffff00", c.vscBack, 0.25) })
    else
        require("vscode").load("light")

        vim.api.nvim_set_hl(0, "NonAscii", { bg = blend("#ff0000", c.vscBack, 0.25) })
    end

    vim.api.nvim_set_hl(0, "DiagnosticVirtualTextError", { fg = blend(c.vscRed, c.vscBack, 0.5) })
    vim.api.nvim_set_hl(0, "DiagnosticVirtualTextHint", { fg = blend(c.vscBlue, c.vscBack, 0.5) })
    vim.api.nvim_set_hl(0, "DiagnosticVirtualTextInfo", { fg = blend(c.vscBlue, c.vscBack, 0.5) })
    vim.api.nvim_set_hl(0, "DiagnosticVirtualTextOk", { fg = blend(c.vscBlueGreen, c.vscBack, 0.5) })
    vim.api.nvim_set_hl(0, "DiagnosticVirtualTextWarn", { fg = blend(c.vscYellow, c.vscBack, 0.5) })
    vim.api.nvim_set_hl(0, "LightBulbVirtualText", { fg = c.vscSuggestion })
    vim.api.nvim_set_hl(0, "SpellBad", { undercurl = true, sp = c.vscRed })
    vim.api.nvim_set_hl(0, "SpellCap", { undercurl = true, sp = c.vscYellow })
    vim.api.nvim_set_hl(0, "SpellLocal", { undercurl = true, sp = c.vscBlueGreen })
    vim.api.nvim_set_hl(0, "SpellRare", { undercurl = true, sp = c.vscBlue })
    vim.api.nvim_set_hl(0, "VirtColumn", { fg = c.vscContext })
    vim.api.nvim_set_hl(0, "TreesitterContextSeparator", { fg = c.vscSplitDark })
    vim.api.nvim_set_hl(0, "ScrollView", { bg = c.vscSplitThumb })
    vim.api.nvim_set_hl(0, "ScrollViewFolds", { fg = c.vscBlue })
    vim.api.nvim_set_hl(0, "ScrollViewConflictsTop", { fg = c.vscRed })
    vim.api.nvim_set_hl(0, "ScrollViewConflictsMiddle", { fg = c.vscRed })
    vim.api.nvim_set_hl(0, "ScrollViewConflictsBottom", { fg = c.vscRed })
    vim.api.nvim_set_hl(0, "EndOfBuffer", { fg = c.vscLineNumber })

    -- TODO: https://github.com/Mofiqul/vscode.nvim/pull/252
    vim.api.nvim_set_hl(0, "@markup.heading.2.markdown", { fg = c.vscBlue, bg = "NONE", bold = true })
    vim.api.nvim_set_hl(0, "@markup.heading.3.markdown", { fg = c.vscBlue, bg = "NONE", bold = true })
    vim.api.nvim_set_hl(0, "@markup.heading.4.markdown", { fg = c.vscBlue, bg = "NONE", bold = true })
    vim.api.nvim_set_hl(0, "@markup.heading.5.markdown", { fg = c.vscBlue, bg = "NONE", bold = true })
    vim.api.nvim_set_hl(0, "@markup.heading.6.markdown", { fg = c.vscBlue, bg = "NONE", bold = true })

    -- Necessary so that indent-blankline.nvim updates its colors when the background changes.
    require("ibl").update()
end

local function set_lualine_theme()
    local c = require("vscode.colors").get_colors()
    local new_theme = nil

    if vim.o.background == "dark" then
        new_theme = {
            normal = {
                a = { fg = c.vscFront, bg = c.vscUiBlue },
                b = { fg = c.vscFront, bg = c.vscTabOther },
                c = { fg = c.vscFront, bg = c.vscTabOutside },
            },
            insert = {
                a = { fg = c.vscFront, bg = c.vscGreen, gui = "bold" },
                b = { fg = c.vscFront, bg = c.vscTabOther },
                c = { fg = c.vscFront, bg = c.vscTabOutside },
            },
            visual = {
                a = { fg = c.vscFront, bg = c.vscOrange, gui = "bold" },
                b = { fg = c.vscFront, bg = c.vscTabOther },
                c = { fg = c.vscFront, bg = c.vscTabOutside },
            },
            replace = {
                a = { fg = c.vscFront, bg = c.vscRed, gui = "bold" },
                b = { fg = c.vscFront, bg = c.vscTabOther },
                c = { fg = c.vscFront, bg = c.vscTabOutside },
            },
            command = {
                a = { fg = c.vscFront, bg = c.vscViolet, gui = "bold" },
                b = { fg = c.vscFront, bg = c.vscTabOther },
                c = { fg = c.vscFront, bg = c.vscTabOutside },
            },
            inactive = {
                a = { fg = c.vscFront, bg = c.vscGray },
                b = { fg = c.vscFront, bg = c.vscTabOther },
                c = { fg = c.vscFront, bg = c.vscTabOutside },
            },
        }
    else
        new_theme = {
            normal = {
                a = { fg = c.vscBack, bg = c.vscUiBlue },
                b = { fg = c.vscFront, bg = c.vscTabOther },
                c = { fg = c.vscFront, bg = c.vscTabOutside },
            },
            insert = {
                a = { fg = c.vscBack, bg = c.vscGreen, gui = "bold" },
                b = { fg = c.vscFront, bg = c.vscTabOther },
                c = { fg = c.vscFront, bg = c.vscTabOutside },
            },
            visual = {
                a = { fg = c.vscBack, bg = c.vscOrange, gui = "bold" },
                b = { fg = c.vscFront, bg = c.vscTabOther },
                c = { fg = c.vscFront, bg = c.vscTabOutside },
            },
            replace = {
                a = { fg = c.vscBack, bg = c.vscRed, gui = "bold" },
                b = { fg = c.vscFront, bg = c.vscTabOther },
                c = { fg = c.vscFront, bg = c.vscTabOutside },
            },
            command = {
                a = { fg = c.vscBack, bg = c.vscPink, gui = "bold" },
                b = { fg = c.vscFront, bg = c.vscTabOther },
                c = { fg = c.vscFront, bg = c.vscTabOutside },
            },
            inactive = {
                a = { fg = c.vscBack, bg = c.vscGray },
                b = { fg = c.vscFront, bg = c.vscTabOther },
                c = { fg = c.vscFront, bg = c.vscTabOutside },
            },
        }
    end

    require("lualine").setup({
        options = {
            theme = new_theme,
        },
    })
end

vim.api.nvim_create_autocmd("OptionSet", {
    pattern = "background",
    callback = function()
        set_global_color_theme()
        set_lualine_theme()
    end,
})
