local wezterm = require("wezterm")

local M = {}

function M.apply_to_config(config)
	-- Allow undercurl etc.
	config.term = "wezterm"

	config.window_padding = {
		left = 0,
		right = "1cell", -- For scroll bar.
		top = 0,
		bottom = 0,
	}

	-- Maximixe screen on startup.
	-- https://wezterm.org/config/lua/gui-events/gui-startup.html
	local mux = wezterm.mux
	wezterm.on("gui-startup", function(cmd)
		local tab, pane, window = mux.spawn_window(cmd or {})
		window:gui_window():maximize()
	end)

	-- https://github.com/wez/wezterm/issues/6334
	-- https://blurbusters.com/faq/benefits-of-frame-rate-above-refresh-rate/#:~:text=Running%20at%20frame%20rates%20much,%2Dbuffered%20modes%2C%20etc
	config.max_fps = 240
	config.animation_fps = 240

	config.audible_bell = "Disabled"
	config.warn_about_missing_glyphs = false
	config.ui_key_cap_rendering = "Emacs"
    config.allow_square_glyphs_to_overflow_width = "Never"
end

return M
