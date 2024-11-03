-- Pull in the wezterm API
local wezterm = require 'wezterm'

-- This will hold the configuration.
local config = wezterm.config_builder()

config.color_scheme = 'Vs Code Dark+ (Gogh)'
config.font_size = 12.0

-- and finally, return the configuration to wezterm
return config
