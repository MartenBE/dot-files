local wezterm = require("wezterm")

local M = {}

function M.apply_to_config(config)
	config.mouse_bindings = {
        --- 3x left-click copies the semantic zone.
		{
			event = { Down = { streak = 3, button = "Left" } },
			action = wezterm.action.SelectTextAtMouseCursor("SemanticZone"),
		},

		-- Scrolling with the mouse wheel.
		{
			event = { Down = { streak = 1, button = { WheelUp = 1 } } },
			mods = "NONE",
			-- action = wezterm.action.ScrollByPage(-0.1),
			action = wezterm.action.ScrollByLine(-3),
			alt_screen = false,
		},
		{
			event = { Down = { streak = 1, button = { WheelDown = 1 } } },
			mods = "NONE",
			-- action = wezterm.action.ScrollByPage(0.1),
			action = wezterm.action.ScrollByLine(3),
			alt_screen = false,
		},

		-- Zoom.
		{
			event = { Down = { streak = 1, button = { WheelUp = 1 } } },
			mods = "CTRL",
			action = wezterm.action.IncreaseFontSize,
		},
		{
			event = { Down = { streak = 1, button = { WheelDown = 1 } } },
			mods = "CTRL",
			action = wezterm.action.DecreaseFontSize,
		},
	}
end

return M
