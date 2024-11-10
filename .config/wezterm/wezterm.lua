local wezterm = require "wezterm"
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

config.leader = { key="a", mods="CTRL" }
config.keys = {
    -- Panes
    { key = "v", mods = "LEADER", action = wezterm.action.SplitVertical },
    { key = "s", mods = "LEADER", action = wezterm.action.SplitHorizontal },
    { key = "c", mods = "LEADER", action = wezterm.action{CloseCurrentPane={confirm=true}} },
    { key = "LeftArrow", mods ="LEADER", action = wezterm.action.ActivatePaneDirection "Left" },
    { key = "RightArrow", mods ="LEADER", action = wezterm.action.ActivatePaneDirection "Right" },
    { key = "UpArrow", mods ="LEADER", action = wezterm.action.ActivatePaneDirection "Up" },
    { key = "DownArrow", mods ="LEADER", action = wezterm.action.ActivatePaneDirection "Down" },
    -- Scroll
    { key = "UpArrow", mods = "CTRL", action = wezterm.action.ScrollToPrompt(-1) },
    { key = "DownArrow", mods = "CTRL", action = wezterm.action.ScrollToPrompt(1) },
    -- Tabs
    { key = "t", mods = "LEADER", action = wezterm.action{SpawnTab="CurrentPaneDomain"} },
    { key = "LeftArrow", mods = "LEADER", action = wezterm.action{ActivateTabRelative=-1} },
    { key = "RightArrow", mods = "LEADER", action = wezterm.action{ActivateTabRelative=1} },
    { key = "q", mods = "LEADER", action = wezterm.action{CloseCurrentTab={confirm=true}} },
}

return config
