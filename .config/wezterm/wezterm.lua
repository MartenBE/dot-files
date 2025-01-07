local wezterm = require("wezterm")
local config = wezterm.config_builder()

config.color_scheme = "SpaceGray Eighties"
config.colors = {
	-- https://github.com/igorkulman/wezterm-vscode-theme/blob/main/vscode.toml
	foreground = "#dcdcdc",
}

config.font_size = 12.0

config.font = wezterm.font("JetBrains Mono")

-- config.font = wezterm.font("Cascadia Code", { weight = "DemiLight" })
-- config.line_height = 1.2

config.enable_scroll_bar = true

-- https://github.com/wez/wezterm/issues/6334
-- https://blurbusters.com/faq/benefits-of-frame-rate-above-refresh-rate/#:~:text=Running%20at%20frame%20rates%20much,%2Dbuffered%20modes%2C%20etc
config.max_fps = 120 --

config.leader = { key = "a", mods = "CTRL" }
config.keys = {
	-- Panes
	{ key = "v", mods = "LEADER", action = wezterm.action.SplitVertical },
	{ key = "s", mods = "LEADER", action = wezterm.action.SplitHorizontal },
	{ key = "c", mods = "LEADER", action = wezterm.action({ CloseCurrentPane = { confirm = true } }) },
	{ key = "h", mods = "LEADER", action = wezterm.action.ActivatePaneDirection("Left") },
	{ key = "j", mods = "LEADER", action = wezterm.action.ActivatePaneDirection("Down") },
	{ key = "k", mods = "LEADER", action = wezterm.action.ActivatePaneDirection("Up") },
	{ key = "l", mods = "LEADER", action = wezterm.action.ActivatePaneDirection("Right") },
	-- Scroll
	-- { key = "b", mods = "CTRL", action = wezterm.action.ScrollToPrompt(-1) },
	-- { key = "f", mods = "CTRL", action = wezterm.action.ScrollToPrompt(1) },
	-- Tabs
	{ key = "t", mods = "LEADER", action = wezterm.action({ SpawnTab = "CurrentPaneDomain" }) },
	{ key = "[", mods = "LEADER", action = wezterm.action({ ActivateTabRelative = -1 }) },
	{ key = "]", mods = "LEADER", action = wezterm.action({ ActivateTabRelative = 1 }) },
	{ key = "q", mods = "LEADER", action = wezterm.action({ CloseCurrentTab = { confirm = true } }) },
	-- Shell history
	-- { key = "n", mods = "CTRL", action = wezterm.action({ SendKey = { key = "DownArrow" } }) },
	-- { key = "p", mods = "CTRL", action = wezterm.action({ SendKey = { key = "UpArrow" } }) },
}

-- TODO: https://github.com/wez/wezterm/issues/6256

-- Start maximized
local mux = wezterm.mux
wezterm.on("gui-startup", function(cmd)
    local tab, pane, window = mux.spawn_window(cmd or {})
    window:gui_window():maximize()
end)

return config
