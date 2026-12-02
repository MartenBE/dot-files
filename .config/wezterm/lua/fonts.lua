local wezterm = require("wezterm")

local M = {}

function M.apply_to_config(config)
    config.font_size = 12.25
	config.font = wezterm.font({
		family = "Monaspace Neon",
		stretch = "Normal",
		style = "Normal",
		weight = "Regular",
		harfbuzz_features = { "calt", "liga", "ss01", "ss02", "ss03", "ss04", "ss05", "ss06", "ss07", "ss08" },
	})
	config.underline_position = "200%"
end

return M
