-- Dependency for indent-blankline.
vim.pack.add({ "https://github.com/Mofiqul/vscode.nvim" })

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

local c = require("vscode.colors").get_colors()

local CustomCursorLineBgColor = "#242526" -- Value from 2026-dark.json in VSCode GitHub repo.

require("vscode").setup({
    italic_comments = true,
    underline_links = true,
    group_overrides = {
        -- https://github.com/microsoft/vscode/tree/main/extensions/theme-defaults/themes
        CursorLine = { bg = CustomCursorLineBgColor }, -- Revert https://github.com/Mofiqul/vscode.nvim/pull/236.
        DiagnosticVirtualTextError = { fg = blend(c.vscRed, c.vscBack, 0.5) }, -- Dimmed vscRed
        DiagnosticVirtualTextHint = { fg = blend(c.vscBlue, c.vscBack, 0.5) }, -- Dimmed vscBlue
        DiagnosticVirtualTextInfo = { fg = blend(c.vscBlue, c.vscBack, 0.5) }, -- Dimmed vscBlue
        DiagnosticVirtualTextOk = { fg = blend(c.vscBlueGreen, c.vscBack, 0.5) }, -- Dimmed vscBlueGreen
        DiagnosticVirtualTextWarn = { fg = blend(c.vscYellow, c.vscBack, 0.5) }, -- Dimmed vscYellow
        DiffDelete = { fg = c.vscGray, bg = c.vscDiffRedDark },
        LightBulbVirtualText = { fg = c.vscSuggestion },
        Pmenu = { bg = CustomCursorLineBgColor },
        SidekickDiffAdd = { bg = c.vscDiffGreenLight },
        SidekickDiffContext = { bg = c.vscDiffGreenDark },
        SidekickDiffDelete = { bg = c.vscDiffRedLight },
        SpellBad = { undercurl = true, sp = c.vscRed },
        SpellCap = { undercurl = true, sp = c.vscYellow },
        SpellLocal = { undercurl = true, sp = c.vscBlueGreen },
        SpellRare = { undercurl = true, sp = c.vscBlue },
        VirtColumn = { fg = c.vscContext },
    },
})
require("vscode").load() -- why?
