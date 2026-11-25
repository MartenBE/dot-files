-- vscode.nvim colors are accessible at: ~/git/personal/vscode.nvim/lua/vscode/colors.lua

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

--- Returns a color of a highlight group set by vscode.nvim, e.g. hl("Normal", "bg").
--- Reading the groups instead of palette keys keeps this file working when the palette changes.
local function hl(name, attr)
    return string.format("#%06X", vim.api.nvim_get_hl(0, { name = name, link = false })[attr])
end

local function set_global_color_theme()
    if vim.o.background == "dark" then
        require("vscode").load("dark")

        -- vim.api.nvim_set_hl(0, "NonAscii", { bg = blend("#ffff00", hl("Normal", "bg"), 0.25) })
    else
        require("vscode").load("light")

        -- vim.api.nvim_set_hl(0, "NonAscii", { bg = blend("#ff0000", hl("Normal", "bg"), 0.25) })
    end

    -- local back = hl("Normal", "bg")
    -- local red = hl("DiagnosticError", "fg")
    -- local yellow = hl("DiagnosticWarn", "fg")
    -- local blue = hl("DiagnosticInfo", "fg")
    -- local blue_green = hl("DiagnosticOk", "fg")

    -- vim.api.nvim_set_hl(0, "DiagnosticVirtualTextError", { fg = blend(red, back, 0.5) })
    -- vim.api.nvim_set_hl(0, "DiagnosticVirtualTextHint", { fg = blend(hl("DiagnosticHint", "fg"), back, 0.5) })
    -- vim.api.nvim_set_hl(0, "DiagnosticVirtualTextInfo", { fg = blend(blue, back, 0.5) })
    -- vim.api.nvim_set_hl(0, "DiagnosticVirtualTextOk", { fg = blend(blue_green, back, 0.5) })
    -- vim.api.nvim_set_hl(0, "DiagnosticVirtualTextWarn", { fg = blend(yellow, back, 0.5) })
    -- vim.api.nvim_set_hl(0, "LightBulbVirtualText", { fg = hl("LspInlayHint", "fg") })
    -- vim.api.nvim_set_hl(0, "SpellBad", { undercurl = true, sp = red })
    -- vim.api.nvim_set_hl(0, "SpellCap", { undercurl = true, sp = yellow })
    -- vim.api.nvim_set_hl(0, "SpellLocal", { undercurl = true, sp = blue_green })
    -- vim.api.nvim_set_hl(0, "SpellRare", { undercurl = true, sp = blue })
    -- vim.api.nvim_set_hl(0, "VirtColumn", { fg = hl("IblIndent", "fg") })
    -- vim.api.nvim_set_hl(0, "TreesitterContextSeparator", { fg = hl("WinSeparator", "fg") })
    -- vim.api.nvim_set_hl(0, "ScrollView", { bg = hl("PmenuThumb", "bg") })
    -- vim.api.nvim_set_hl(0, "ScrollViewFolds", { fg = blue })
    -- vim.api.nvim_set_hl(0, "ScrollViewConflictsTop", { fg = red })
    -- vim.api.nvim_set_hl(0, "ScrollViewConflictsMiddle", { fg = red })
    -- vim.api.nvim_set_hl(0, "ScrollViewConflictsBottom", { fg = red })
    -- vim.api.nvim_set_hl(0, "EndOfBuffer", { fg = hl("LineNr", "fg") })

    -- Necessary so that indent-blankline.nvim updates its colors when the background changes.
    require("ibl").update()
end

local function set_lualine_theme()
    -- vscode.nvim's lualine theme picks its colors when it's loaded, so reload it for the current background.
    package.loaded["lualine.themes.vscode"] = nil

    require("lualine").setup({
        options = {
            theme = require("lualine.themes.vscode"),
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
