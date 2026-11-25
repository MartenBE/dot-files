-- Retro (powerline-style) tab bar, coloured from lua/colors.lua.
local wezterm = require("wezterm")
local colors = require("lua.colors")

local DIVIDER = utf8.char(0xe0b0)

local M = {}

function M.apply_to_config(config)
	config.use_fancy_tab_bar = false
	config.tab_max_width = 32

	wezterm.on("format-tab-title", function(tab, tabs, panes, _config, hover, max_width)
		local scheme = colors.current_scheme()
		local t = tab.is_active and scheme.tabs.active or scheme.tabs.inactive
		local title = wezterm.truncate_right(" " .. (tab.tab_index + 1) .. " " .. tab.active_pane.title .. " ", max_width - 2)
		return {
			{ Background = { Color = t.bg } },
			{ Foreground = { Color = scheme.colors.tab_bar.background } },
			{ Text = DIVIDER },
			{ Background = { Color = t.bg } },
			{ Foreground = { Color = t.fg } },
			{ Text = title },
			{ Background = { Color = scheme.colors.tab_bar.background } },
			{ Foreground = { Color = t.bg } },
			{ Text = DIVIDER },
		}
	end)
end

return M
