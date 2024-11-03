-- Pull in the wezterm API
local wezterm = require 'wezterm'

-- This will hold the configuration.
local config = wezterm.config_builder()

config.color_scheme = 'Vs Code Dark+ (Gogh)'
config.font_size = 12.0

local act = wezterm.action
config.keys = {
    { key = 'UpArrow', mods = 'CTRL', action = act.ScrollToPrompt(-1) },
    { key = 'DownArrow', mods = 'CTRL', action = act.ScrollToPrompt(1) },
}

-- and finally, return the configuration to wezterm
return config
