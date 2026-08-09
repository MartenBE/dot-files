local wezterm = require("wezterm")

local M = {}

function M.apply_to_config(config)
    -- Fira Code ---------------------------------------------------------------

    -- config.font_size = 12.5
	-- config.font = wezterm.font("Fira Code Nerd Font")
	-- config.underline_position = "200%"
	-- config.underline_thickness = "200%"
	-- config.cell_width = 0.95

    -- JetBrains Mono ----------------------------------------------------------

	-- config.font_size = 12.5
	-- config.font = wezterm.font("JetBrainsMono Nerd Font")

    -- Monaspace Neon ----------------------------------------------------------

	-- https://gist.github.com/ErebusBat/9744f25f3735c1e0491f6ef7f3a9ddc3
	config.font_size = 12.25
	config.font = wezterm.font({
		family = "Monaspace Neon",
		stretch = "Normal",
		style = "Normal",
		weight = "Regular",
		harfbuzz_features = { "calt", "liga", "ss01", "ss02", "ss03", "ss04", "ss05", "ss06", "ss07", "ss08" },
	})
	config.underline_position = "200%"
	config.cell_width = 0.95
	config.line_height = 1.05
end

return M
