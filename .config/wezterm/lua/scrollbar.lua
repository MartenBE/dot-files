local wezterm = require("wezterm")

local M = {}

function M.apply_to_config(config)
	config.enable_scroll_bar = true
	config.scrollback_lines = 1000000

    -- Only show the statusbar when necessary.
	-- https://github.com/wezterm/wezterm/discussions/2590#discussioncomment-10330315
	wezterm.on("update-status", function(window, pane)
		local overrides = window:get_config_overrides() or {}
		local dimensions = pane:get_dimensions()

		local should_enable_scrollbar = dimensions.scrollback_rows > dimensions.viewport_rows
			and not pane:is_alt_screen_active()

		-- If-else necessary to prevent infinite loop of window-config-reloaded events.
		if overrides.enable_scroll_bar ~= should_enable_scrollbar then
			overrides.enable_scroll_bar = should_enable_scrollbar
			window:set_config_overrides(overrides)
		end
	end)
end

return M
