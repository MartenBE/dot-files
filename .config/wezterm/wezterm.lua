local wezterm = require("wezterm")
local config = wezterm.config_builder()

-- Start shell as non-login shell instead of a login shell (wezterm default behavior).
-- Necessary to read e.g. `~/.bashrc`, ... .
-- https://github.com/wezterm/wezterm/issues/4914
-- https://github.com/wezterm/wezterm/issues/6072
config.default_prog = { os.getenv("SHELL") }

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
