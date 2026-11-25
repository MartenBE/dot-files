-- Colour scheme that follows the system light/dark appearance.
-- New `colors` only reach newly created windows, so existing windows get them pushed
-- via `set_config_overrides` on `window-config-reloaded`.

local wezterm = require("wezterm")

-- Based on an old version of https://github.com/Mofiqul/vscode.nvim
local palette = {
	dark = {
		front = "#d4d4d4",
		back = "#1e1e1e",
		cursor = "#aeafad",
		selection = "#264f78",
		split = "#444444",
		thumb = "#424242",
		red = "#f44747", green = "#6a9955", yellow = "#d7ba7d", blue = "#569cd6",
		magenta = "#c586c0", cyan = "#4ec9b0", gray = "#808080",
		tab_outside = "#252526",
		tab_other = "#2d2d2d",
		tab_active = "#007acc",
	},
	light = {
		front = "#000000",
		back = "#ffffff",
		cursor = "#000000",
		selection = "#add6ff",
		split = "#dddddd",
		thumb = "#c1c1c1",
		red = "#cd3131", green = "#008000", yellow = "#795e26", blue = "#0000ff",
		magenta = "#af00db", cyan = "#16825d", gray = "#808080",
		tab_outside = "#f3f3f3",
		tab_other = "#ececec",
		tab_active = "#007acc",
	},
}

local function make_scheme(p)
	return {
		colors = {
			foreground = p.front,
			background = p.back,
			cursor_bg = p.cursor,
			cursor_fg = p.back,
			cursor_border = p.cursor,
			selection_fg = p.front,
			selection_bg = p.selection,
			scrollbar_thumb = p.thumb,
			split = p.split,
			ansi = { p.back, p.red, p.green, p.yellow, p.blue, p.magenta, p.cyan, p.front },
			brights = { p.gray, p.red, p.green, p.yellow, p.blue, p.magenta, p.cyan, p.front },
			tab_bar = { background = p.tab_outside },
		},
		tabs = {
			active = { fg = "#ffffff", bg = p.tab_active },
			inactive = { fg = p.front, bg = p.tab_other },
		},
	}
end

local SCHEMES = { dark = make_scheme(palette.dark), light = make_scheme(palette.light) }

local function scheme_for_appearance(appearance)
	if appearance:find("Dark") then
		return SCHEMES.dark
	end
	return SCHEMES.light
end

local M = {}

function M.current_scheme()
	return scheme_for_appearance((wezterm.gui and wezterm.gui.get_appearance()) or "Dark")
end

function M.apply_to_config(config)
	config.colors = M.current_scheme().colors

	wezterm.on("window-config-reloaded", function(window, pane)
		local overrides = window:get_config_overrides() or {}
		local s = scheme_for_appearance(window:get_appearance())

		if overrides.colors == nil or overrides.colors.background ~= s.colors.background then
			overrides.colors = s.colors
			window:set_config_overrides(overrides)
		end
	end)
end

return M
