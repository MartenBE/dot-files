-- Colour scheme that follows the system light/dark appearance.
-- wezterm does re-evaluate the config when the appearance changes, but the new
-- `colors` only reach *newly created* windows; already-open ones keep their old
-- palette. Pushing the palette per window via `set_config_overrides` on 
-- `window-config-reloaded` is what makes existing windows follow along.

local wezterm = require("wezterm")

-- Based on https://github.com/Mofiqul/vscode.nvim/blob/main/lua/vscode/colors.lua.
local colors = {
	dark = {
		vscFront = "#d4d4d4",
		vscBack = "#1f1f1f",

		vscGray = "#808080",
		vscViolet = "#646695",
		vscBlue = "#569cd6",
		vscAccentBlue = "#4fc1ff",
		vscDarkBlue = "#223e55",
		vscMediumBlue = "#18a2fe",
		vscDisabledBlue = "#729db3",
		vscLightBlue = "#9cdcfe",
		vscGreen = "#6a9955",
		vscBlueGreen = "#4ec9b0",
		vscLightGreen = "#b5cea8",
		vscRed = "#f44747",
		vscOrange = "#ce9178",
		vscLightRed = "#d16969",
		vscYellowOrange = "#d7ba7d",
		vscYellow = "#dcdcaa",
		vscDarkYellow = "#ffd602",
		vscPink = "#c586c0",

		vscSplitDark = "#444444",
		vscSplitThumb = "#424242",

		vscSuggestion = "#6a6a6a",

		vscCursorLight = "#aeafad",
		vscSelection = "#264f78",

		vscTabOutside = "#252526",
		vscTabOther = "#2d2d2d",

		vscLeftMid = "#373737",

		vscUiBlue = "#084671",
	},
	light = {
		vscFront = "#343434",
		vscBack = "#ffffff",

		vscGray = "#000000",
		vscViolet = "#000080",
		vscBlue = "#0000ff",
		vscAccentBlue = "#4fc1ff",
		vscDarkBlue = "#007acc",
		vscMediumBlue = "#18a2fe",
		vscDisabledBlue = "#729db3",
		vscLightBlue = "#0451a5",
		vscGreen = "#008000",
		vscBlueGreen = "#16825d",
		vscLightGreen = "#098658",
		vscRed = "#ff0000",
		vscOrange = "#c72e0f",
		vscLightRed = "#a31515",
		vscYellowOrange = "#800000",
		vscYellow = "#795e26",
		vscPink = "#af00db",

		vscSplitDark = "#dddddd",
		vscSplitThumb = "#dfdfdf",

		vscSuggestion = "#868686",

		vscCursorDark = "#6f6f6f",
		vscSelection = "#add6ff",

		vscTabOutside = "#e8e8e8",
		vscTabOther = "#cecece",

		vscLeftMid = "#e5e5e5",

		vscUiBlue = "#084671",
	},
}

local SCHEMES = {
	dark = {
		-- https://wezterm.org/config/appearance.html#color-scheme
		colors = {
			-- The default text color.
			foreground = colors.dark.vscFront,
			-- The default background color.
			background = colors.dark.vscBack,

			-- Overrides the cell background color when the current cell is
			-- occupied by the cursor and the cursor style is set to Block.
			cursor_bg = colors.dark.vscCursorLight,
			-- Overrides the text color when the current cell is occupied by the
			-- cursor.
			cursor_fg = colors.dark.vscBack,
			-- Specifies the border color of the cursor when the cursor style is
			-- set to Block, or the color of the vertical or horizontal bar when
			-- the cursor style is set to Bar or Underline.
			cursor_border = colors.dark.vscCursorLight,

			-- The foreground color of selected text.
			selection_fg = colors.dark.vscFront,
			-- The background color of selected text.
			selection_bg = colors.dark.vscSelection,

			-- The color of the scrollbar "thumb"; the portion that represents
			-- the current viewport.
			scrollbar_thumb = colors.dark.vscSplitThumb,

			-- The color of the split lines between panes.
			split = colors.dark.vscSplitDark,

			ansi = {
				"#000000", --  0 black
				colors.dark.vscRed, --  1 red
				colors.dark.vscGreen, --  2 green
				colors.dark.vscYellowOrange, --  3 yellow
				colors.dark.vscBlue, --  4 blue
				colors.dark.vscViolet, --  5 magenta
				colors.dark.vscBlueGreen, --  6 cyan
				colors.dark.vscFront, --  7 white
			},

			brights = {
				colors.dark.vscSuggestion, --  8 bright black
				colors.dark.vscLightRed, --  9 bright red
				colors.dark.vscLightGreen, -- 10 bright green
				colors.dark.vscYellow, -- 11 bright yellow
				colors.dark.vscLightBlue, -- 12 bright blue
				colors.dark.vscPink, -- 13 bright magenta
				colors.dark.vscBlueGreen, -- 14 bright cyan
				"#ffffff", -- 15 bright white
			},

			indexed = {
                -- Indexes guessed according to color conversion script
				[174] = colors.dark.vscOrange,
                [24] = colors.dark.vscUiBlue, -- Prompt a
                [236] = colors.dark.vscTabOther, -- Prompt b
                [235] = colors.dark.vscTabOutside, -- Prompt c
			},

			-- When the IME, a dead key or a leader key are being processed and
			-- are effectively holding input pending the result of input
			-- composition, change the cursor to this color to give a visual cue
			-- about the compose state.
			compose_cursor = colors.dark.vscOrange,

			-- TODO
			-- -- Colors for copy_mode and quick_select
			-- -- available since: 20220807-113146-c2fee766
			-- -- In copy_mode, the color of the active text is:
			-- -- 1. copy_mode_active_highlight_* if additional text was selected using the mouse
			-- -- 2. selection_* otherwise
			-- copy_mode_active_highlight_bg = { Color = "#000000" },
			-- -- use `AnsiColor` to specify one of the ansi color palette values
			-- -- (index 0-15) using one of the names "Black", "Maroon", "Green",
			-- --  "Olive", "Navy", "Purple", "Teal", "Silver", "Grey", "Red", "Lime",
			-- -- "Yellow", "Blue", "Fuchsia", "Aqua" or "White".
			-- copy_mode_active_highlight_fg = { AnsiColor = "Black" },
			-- copy_mode_inactive_highlight_bg = { Color = "#52ad70" },
			-- copy_mode_inactive_highlight_fg = { AnsiColor = "White" },
			--
			-- quick_select_label_bg = { Color = "peru" },
			-- quick_select_label_fg = { Color = "#ffffff" },
			-- quick_select_match_bg = { AnsiColor = "Navy" },
			-- quick_select_match_fg = { Color = "#ffffff" },
			--
			-- input_selector_label_bg = { AnsiColor = "Black" }, -- (*Since: Nightly Builds Only*)
			-- input_selector_label_fg = { Color = "#ffffff" }, -- (*Since: Nightly Builds Only*)
			--
			-- launcher_label_bg = { AnsiColor = "Black" }, -- (*Since: Nightly Builds Only*)
			-- launcher_label_fg = { Color = "#ffffff" }, -- (*Since: Nightly Builds Only*)

			tab_bar = {
				background = colors.dark.vscTabOutside,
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
			active = { fg = colors.dark.vscFront, bg = colors.dark.vscUiBlue },
			inactive = { fg = colors.dark.vscFront, bg = colors.dark.vscTabOther },
			inactive_hover = { fg = colors.dark.vscFront, bg = colors.dark.vscLeftMid },
		},
	},
	light = {
		colors = {
			foreground = colors.light.vscFront,
			background = colors.light.vscBack,

			cursor_bg = colors.light.vscCursorDark,
			cursor_fg = colors.light.vscBack,
			cursor_border = colors.light.vscCursorDark,

			selection_fg = colors.light.vscFront,
			selection_bg = colors.light.vscSelection,

			scrollbar_thumb = colors.light.vscSplitThumb,

			split = colors.light.vscSplitDark,

			ansi = {
				"#000000", -- 0 black
				colors.light.vscRed, -- 1 red
				colors.light.vscGreen, -- 2 green
				colors.light.vscYellowOrange, -- 3 yellow
				colors.light.vscBlue, -- 4 blue
				colors.light.vscViolet, -- 5 magenta
				colors.light.vscBlueGreen, -- 6 cyan
				colors.light.vscBack, -- 7 white
			},

			brights = {
				colors.light.vscSuggestion, -- 8  bright black
				colors.light.vscLightRed, -- 9  bright red
				colors.light.vscLightGreen, -- 10 bright green
				colors.light.vscYellow, -- 11 bright yellow
				colors.light.vscLightBlue, -- 12 bright blue
				colors.light.vscPink, -- 13 bright magenta
				colors.light.vscBlueGreen, -- 14 bright cyan
				"#ffffff", -- 15 bright white
			},

			indexed = {
				[174] = colors.light.vscOrange,
                [24] = colors.light.vscUiBlue,
                [236] = colors.light.vscTabOther,
                [235] = colors.light.vscTabOutside,
			},

			compose_cursor = colors.light.vscOrange,

			tab_bar = {
				background = colors.light.vscTabOutside,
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
		tabs = {
			active = { fg = colors.light.vscBack, bg = colors.light.vscUiBlue },
			inactive = { fg = colors.light.vscFront, bg = colors.light.vscTabOther },
			inactive_hover = { fg = colors.light.vscFront, bg = colors.light.vscLeftMid },
		},
	},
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
	wezterm.on("window-config-reloaded", function(window)
		local overrides = window:get_config_overrides() or {}
		local s = scheme_for_appearance(window:get_appearance())

		if overrides.colors == nil or overrides.colors.background ~= s.colors.background then
            overrides.colors = s.colors
			window:set_config_overrides(overrides)
		end
	end)
end

return M
