local wezterm = require("wezterm")
local config = wezterm.config_builder()

config.font = wezterm.font("JetBrainsMono Nerd Font")
config.font_size = 11.0
config.enable_scroll_bar = true
config.scrollback_lines = 100000

require("lua.colors").apply_to_config(config)
require("lua.tabbar").apply_to_config(config)

return config
