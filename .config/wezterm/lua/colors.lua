-- Colour scheme that follows the system light/dark appearance.
-- wezterm does re-evaluate the config when the appearance changes, but the new
-- `colors` only reach *newly created* windows; already-open ones keep their old
-- palette. Pushing the palette per window via `set_config_overrides` on
-- `window-config-reloaded` is what makes existing windows follow along.

local wezterm = require("wezterm")

-- VS Code "Dark Modern" / "Light Modern", matching vscode.nvim (~/git/personal/vscode.nvim):
-- the terminal uses VS Code's integrated terminal colors (terminal.*), the tab bar the status bar
-- colors that vscode.nvim's lualine theme uses.
local colors = {
	dark = {
		foreground = "#cccccc", -- editor.foreground
		background = "#1f1f1f", -- editor.background
		cursor = "#cccccc", -- terminalCursor.foreground is unset in Dark Modern: VS Code falls back to terminal.foreground
		selection = "#264f78", -- editor.selectionBackground
		scrollbar_thumb = "#434343", -- scrollbarSlider.background, blended onto the background
		split = "#2b2b2b", -- panel.border
		compose_cursor = "#ce9178",

		-- terminal.ansi*
		ansi = { "#000000", "#cd3131", "#0dbc79", "#e5e510", "#2472c8", "#bc3fbc", "#11a8cd", "#e5e5e5" },
		brights = { "#666666", "#f14c4c", "#23d18b", "#f5f543", "#3b8eea", "#d670d6", "#29b8db", "#e5e5e5" },

		tab_bar = "#181818", -- statusBar.background
		tab_active_fg = "#ffffff",
		tab_active_bg = "#0078d4", -- accent (statusBarItem.remoteBackground)
		tab_inactive_fg = "#cccccc",
		tab_inactive_bg = "#2b2b2b",
		tab_hover_bg = "#2a2d2e", -- list.hoverBackground
	},
	light = {
		foreground = "#3b3b3b",
		background = "#ffffff",
		cursor = "#3b3b3b", -- terminal.foreground, like in dark mode; deliberately not Light Modern's blue terminalCursor.foreground (#005fb8)
		selection = "#add6ff",
		scrollbar_thumb = "#c1c1c1",
		split = "#e5e5e5",
		compose_cursor = "#a31515",

		ansi = { "#000000", "#cd3131", "#107c10", "#949800", "#0451a5", "#bc05bc", "#0598bc", "#555555" },
		brights = { "#666666", "#f14c4c", "#14ce14", "#b5ba00", "#3b8eea", "#d670d6", "#29b8db", "#a5a5a5" },

		tab_bar = "#f8f8f8",
		tab_active_fg = "#ffffff",
		tab_active_bg = "#005fb8",
		tab_inactive_fg = "#3b3b3b",
		tab_inactive_bg = "#e5e5e5",
		tab_hover_bg = "#f2f2f2",
	},
}

local function make_scheme(c)
	return {
		-- https://wezterm.org/config/appearance.html#color-scheme
		colors = {
			-- The default text color.
			foreground = c.foreground,
			-- The default background color.
			background = c.background,

			-- Overrides the cell background color when the current cell is
			-- occupied by the cursor and the cursor style is set to Block.
			cursor_bg = c.cursor,
			-- Overrides the text color when the current cell is occupied by the
			-- cursor.
			cursor_fg = c.background,
			-- Specifies the border color of the cursor when the cursor style is
			-- set to Block, or the color of the vertical or horizontal bar when
			-- the cursor style is set to Bar or Underline.
			cursor_border = c.cursor,

			-- The foreground color of selected text.
			selection_fg = c.foreground,
			-- The background color of selected text.
			selection_bg = c.selection,

			-- The color of the scrollbar "thumb"; the portion that represents
			-- the current viewport.
			scrollbar_thumb = c.scrollbar_thumb,

			-- The color of the split lines between panes.
			split = c.split,

			ansi = c.ansi,
			brights = c.brights,

			-- When the IME, a dead key or a leader key are being processed and
			-- are effectively holding input pending the result of input
			-- composition, change the cursor to this color to give a visual cue
			-- about the compose state.
			compose_cursor = c.compose_cursor,

			tab_bar = {
				background = c.tab_bar,
				inactive_tab_hover = {
					italic = false,
					bg_color = "#ff0000", -- Hack to make `italic = false` work. Overwritten by tabbar.lua.
					fg_color = "#ff0000", -- Hack to make `italic = false` work. Overwritten by tabbar.lua.
				},
				new_tab_hover = {
					italic = false,
					bg_color = "#ff0000", -- Hack to make `italic = false` work. Overwritten by tabbar.lua.
					fg_color = "#ff0000", -- Hack to make `italic = false` work. Overwritten by tabbar.lua.
				},
			},
		},
		-- Not part of `colors`: wezterm's TabBarColors has no `tab` field, and
		-- the retro tab bar is drawn by `format-tab-title` anyway.
		tabs = {
			active = { fg = c.tab_active_fg, bg = c.tab_active_bg },
			inactive = { fg = c.tab_inactive_fg, bg = c.tab_inactive_bg },
			inactive_hover = { fg = c.tab_inactive_fg, bg = c.tab_hover_bg },
		},
	}
end

local SCHEMES = {
	dark = make_scheme(colors.dark),
	light = make_scheme(colors.light),
}

local function scheme_for_appearance(appearance)
	if appearance:find("Dark") then
		return SCHEMES.dark
	else
		return SCHEMES.light
	end
end

local function current_appearance()
	return (
		(wezterm.gui and wezterm.gui.get_appearance()) or "Dark" -- Fallback.
	)
end

--------------------------------------------------------------------------------

-- Compares two color tables deeply, so a change to any color (not just the background) is noticed.
local function same_colors(a, b)
	if type(a) ~= "table" or type(b) ~= "table" then
		return a == b
	end
	for key, value in pairs(a) do
		if not same_colors(value, b[key]) then
			return false
		end
	end
	for key in pairs(b) do
		if a[key] == nil then
			return false
		end
	end
	return true
end

local M = {}

function M.current_scheme()
	return scheme_for_appearance(current_appearance())
end

function M.apply_to_config(config)
	local scheme = M.current_scheme()

	config.colors = scheme.colors

	-- Necessary because the new `colors` only reach newly created windows;
	-- already-open ones keep their old palette. (The tab bar escapes this
	-- because it isn't painted from the pane palette). This makes existing
	-- windows follow along.
	wezterm.on("window-config-reloaded", function(window, pane)
		local overrides = window:get_config_overrides() or {}
		local s = scheme_for_appearance(window:get_appearance())

		-- Compare all colors: e.g. a changed tab bar color with an unchanged background must still apply.
		-- Only set overrides when something differs, otherwise this event loops forever.
		if not same_colors(overrides.colors, s.colors) then
			overrides.colors = s.colors
			window:set_config_overrides(overrides)
		end
	end)
end

return M
