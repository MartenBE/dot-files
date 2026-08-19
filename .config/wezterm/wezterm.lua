local wezterm = require("wezterm")
local config = wezterm.config_builder()

-- `setup()` if config not required, otherwise `apply_to_config()`.

-- config
front_end = "Software"
require("lua.appearance").apply_to_config(config)
require("lua.colors").apply_to_config(config)
require("lua.fonts").apply_to_config(config)
require("lua.keys").apply_to_config(config)
require("lua.mouse").apply_to_config(config)
require("lua.scrollbar").apply_to_config(config)
require("lua.tabbar").apply_to_config(config)

-- plugins
require("lua.plugins.smart-splits").apply_to_config(config)

return config
