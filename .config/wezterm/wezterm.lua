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

config.leader = { key="a", mods="CTRL" }
config.keys = {
    { key = "v", mods = "LEADER", action = wezterm.action.SplitVertical },
    { key = "s", mods = "LEADER", action = wezterm.action.SplitHorizontal },
    { key = "LeftArrow", mods ="LEADER", action = wezterm.action.ActivatePaneDirection "Left" },
    { key = "RightArrow", mods ="LEADER", action = wezterm.action.ActivatePaneDirection "Right" },
    { key = "UpArrow", mods ="LEADER", action = wezterm.action.ActivatePaneDirection "Up" },
    { key = "DownArrow", mods ="LEADER", action = wezterm.action.ActivatePaneDirection "Down" },
    { key = "UpArrow", mods = "CTRL", action = wezterm.action.ScrollToPrompt(-1) },
    { key = "DownArrow", mods = "CTRL", action = wezterm.action.ScrollToPrompt(1) },
}

return config

