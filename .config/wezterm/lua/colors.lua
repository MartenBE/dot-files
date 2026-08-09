-- Colour scheme that follows the system light/dark appearance.
-- wezterm does re-evaluate the config when the appearance changes, but the new
-- `colors`/`color_scheme` only reach *newly created* windows; already-open ones
-- keep their old palette. Pushing the palette per window via
-- `set_config_overrides` on `window-config-reloaded` is what makes existing
-- windows follow along.

local wezterm = require("wezterm")

-- Based on https://github.com/Mofiqul/vscode.nvim/blob/main/lua/vscode/colors.lua.
local colors = {
	dark = {
		foreground = "#d4d4d4",
		background = "#1f1f1f",
		vscSplitDark = "#444444",
		vscTabOutside = "#252526",
		vscGray = "#808080",
		vscTabOther = "#2d2d2d",
		vscPopupFront = "#bbbbbb",
		vscLeftMid = "#373737",
        vscUiBlue = "#084671",
	},
	light = {
		foreground = "#000000",
		background = "#ffffff",
		vscSplitDark = "#dddddd",
		vscTabOutside = "#e8e8e8",
		vscGray = "#6b6b6b",
		vscTabOther = "#cecece",
		vscPopupFront = "#000000",
		vscLeftMid = "#e5e5e5",
        vscUiBlue = "#084671",
	},
}

local SCHEMES = {
	dark = {
		color_scheme = "SpaceGray Eighties",
		colors = {
			foreground = colors.dark.foreground,
			background = colors.dark.background,
			scrollbar_thumb = colors.dark.vscSplitDark,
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
			active = { fg = colors.dark.foreground, bg = colors.dark.vscUiBlue },
			inactive = { fg = colors.dark.foreground, bg = colors.dark.vscTabOther },
			inactive_hover = { fg = colors.dark.foreground, bg = colors.dark.vscLeftMid },
		},
	},
	light = {
		color_scheme = "AtomOneLight",
		colors = {
			foreground = colors.light.foreground,
			background = colors.light.background,
			scrollbar_thumb = colors.light.vscSplitDark,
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
			active = { fg = colors.light.background, bg = colors.light.vscUiBlue },
			inactive = { fg = colors.light.foreground, bg = colors.light.vscTabOther },
			inactive_hover = { fg = colors.light.foreground, bg = colors.light.vscLeftMid },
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
        (wezterm.gui and wezterm.gui.get_appearance())
		or "Dark" -- Fallback.
	)
end

--------------------------------------------------------------------------------

local M = {}

function M.current_scheme()
	return scheme_for_appearance(current_appearance())
end

function M.apply_to_config(config)
	local scheme = M.current_scheme()

	config.color_scheme = scheme.color_scheme
	config.colors = scheme.colors

    -- Necessary because the new `colors`/`color_scheme` only reach newly
    -- created windows; already-open ones keep their old palette.
    -- (The tab bar escapes this because it isn't painted from the pane palette).
    -- This makes existing windows follow along.
	wezterm.on("window-config-reloaded", function(window)
		local overrides = window:get_config_overrides() or {}
		local s = scheme_for_appearance(window:get_appearance())

		if overrides.color_scheme ~= s.color_scheme then
			overrides.color_scheme = s.color_scheme
			overrides.colors = s.colors
			window:set_config_overrides(overrides)
		end
	end)
end

return M
