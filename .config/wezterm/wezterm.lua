local wezterm = require("wezterm")
local smart_splits = wezterm.plugin.require("https://github.com/mrjones2014/smart-splits.nvim")
local config = wezterm.config_builder()

-- GUI -------------------------------------------------------------------------

-- Allow undercurl etc.
config.term = "wezterm"

local light_theme = "AtomOneLight"
local light_colors = {
	foreground = "#000000",
	background = "#ffffff",
	scrollbar_thumb = "#444444",
}
local dark_theme = "SpaceGray Eighties"
local dark_colors = {
	-- https://github.com/igorkulman/wezterm-vscode-theme/blob/main/vscode.toml
	foreground = "#cccccc",
	background = "#1f1f1f",
	scrollbar_thumb = "#444444",
}

config.color_scheme = dark_theme
config.colors = dark_colors

-- config.font_size = 12.5
-- config.font = wezterm.font("Fira Code Nerd Font")
-- config.underline_position = "200%"
-- config.underline_thickness = "200%"
-- config.cell_width = 0.95

-- config.font_size = 12.5
-- config.font = wezterm.font("JetBrainsMono Nerd Font")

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

config.window_padding = {
	left = 0,
	right = "1cell", -- For scroll bar.
	top = 0,
	bottom = 0,
}

config.enable_scroll_bar = true
config.scrollback_lines = 1000000
-- https://github.com/wezterm/wezterm/discussions/2590#discussioncomment-10330315
wezterm.on("update-status", function(window, pane)
	local overrides = window:get_config_overrides() or {}
	local dimensions = pane:get_dimensions()

	overrides.enable_scroll_bar = dimensions.scrollback_rows > dimensions.viewport_rows
		and not pane:is_alt_screen_active()

	window:set_config_overrides(overrides)
end)

-- local mux = wezterm.mux
-- wezterm.on("gui-startup", function(cmd)
-- 	local tab, pane, window = mux.spawn_window(cmd or {})
-- 	window:gui_window():maximize()
-- end)

-- https://github.com/wez/wezterm/issues/6334
-- https://blurbusters.com/faq/benefits-of-frame-rate-above-refresh-rate/#:~:text=Running%20at%20frame%20rates%20much,%2Dbuffered%20modes%2C%20etc
config.max_fps = 120
config.animation_fps = 120

config.audible_bell = "Disabled"
config.warn_about_missing_glyphs = false
config.ui_key_cap_rendering = "Emacs"

-- # TODO: learn more about QuickSelect and how to use it. https://wezterm.org/quickselect.html.

-- Functions -------------------------------------------------------------------

-- Custom event to toggle color scheme. Fire it `config.keys`.
wezterm.on("toggle-color-scheme", function(window, pane)
	local overrides = window:get_config_overrides() or {}
	if overrides.color_scheme == light_theme then
		overrides.color_scheme = dark_theme
		overrides.colors = dark_colors
	else
		overrides.color_scheme = light_theme
		overrides.colors = light_colors
	end
	window:set_config_overrides(overrides)
end)

-- Smart splits (neovim) -------------------------------------------------------

smart_splits.apply_to_config(config)

-- Keys ------------------------------------------------------------------------

config.disable_default_key_bindings = true
config.leader = { key = " ", mods = "SHIFT" }
config.keys = {
	-- https://wezfurlong.org/wezterm/config/keys.html
	-- https://wezfurlong.org/wezterm/config/default-keys.html
	-- https://wezfurlong.org/wezterm/config/lua/keyassignment/index.html
	-- Copy/Paste
	{ key = "c", mods = "CTRL|SHIFT", action = wezterm.action.CopyTo("Clipboard") },
	{ key = "v", mods = "CTRL|SHIFT", action = wezterm.action.PasteFrom("Clipboard") },
	{ key = "Insert", mods = "SHIFT", action = wezterm.action.PasteFrom("PrimarySelection") },
	-- Panes
	{ key = "v", mods = "LEADER", action = wezterm.action.SplitVertical },
	{ key = "s", mods = "LEADER", action = wezterm.action.SplitHorizontal },
	{ key = "q", mods = "LEADER", action = wezterm.action({ CloseCurrentPane = { confirm = true } }) },
	{ key = "h", mods = "CTRL", action = wezterm.action.ActivatePaneDirection("Left") },
	{ key = "j", mods = "CTRL", action = wezterm.action.ActivatePaneDirection("Down") },
	{ key = "k", mods = "CTRL", action = wezterm.action.ActivatePaneDirection("Up") },
	{ key = "l", mods = "CTRL", action = wezterm.action.ActivatePaneDirection("Right") },
	{ key = "w", mods = "LEADER", action = wezterm.action.ActivatePaneDirection("Next") },
	-- Resize font
	{ key = "+", mods = "CTRL", action = wezterm.action.IncreaseFontSize },
	{ key = "-", mods = "CTRL", action = wezterm.action.DecreaseFontSize },
	{ key = "0", mods = "CTRL", action = wezterm.action.ResetFontSize },
	-- Scroll
	{ key = "d", mods = "LEADER", action = wezterm.action.ScrollByPage(0.5) },
	{ key = "u", mods = "LEADER", action = wezterm.action.ScrollByPage(-0.5) },
	{ key = "{", mods = "LEADER", action = wezterm.action.ScrollToPrompt(-1) },
	{ key = "}", mods = "LEADER", action = wezterm.action.ScrollToPrompt(1) },
	{ key = "l", mods = "LEADER", action = wezterm.action.ClearScrollback("ScrollbackAndViewport") },
	-- Tabs
	{ key = "t", mods = "LEADER", action = wezterm.action({ SpawnTab = "CurrentPaneDomain" }) },
	{ key = "p", mods = "LEADER", action = wezterm.action({ ActivateTabRelative = -1 }) },
	{ key = "n", mods = "LEADER", action = wezterm.action({ ActivateTabRelative = 1 }) },
	{ key = "1", mods = "LEADER", action = wezterm.action({ ActivateTab = 0 }) },
	{ key = "2", mods = "LEADER", action = wezterm.action({ ActivateTab = 1 }) },
	{ key = "3", mods = "LEADER", action = wezterm.action({ ActivateTab = 2 }) },
	{ key = "4", mods = "LEADER", action = wezterm.action({ ActivateTab = 3 }) },
	{ key = "5", mods = "LEADER", action = wezterm.action({ ActivateTab = 4 }) },
	{ key = "6", mods = "LEADER", action = wezterm.action({ ActivateTab = 5 }) },
	{ key = "7", mods = "LEADER", action = wezterm.action({ ActivateTab = 6 }) },
	{ key = "8", mods = "LEADER", action = wezterm.action({ ActivateTab = 7 }) },
	{ key = "9", mods = "LEADER", action = wezterm.action({ ActivateTab = -1 }) },
	-- Other
	{ key = "F1", mods = "LEADER", action = wezterm.action.ActivateCommandPalette },
	{
		key = "r",
		mods = "LEADER",
		action = wezterm.action.SendString('\x03\x15exec "${SHELL}" # Restarting current shell.\n'),
	}, -- 0x03 = Ctrl-C, 0x15 = Ctrl-U.
	{ key = "i", mods = "LEADER", action = wezterm.action.CharSelect },
	{ key = "/", mods = "LEADER", action = wezterm.action.Search({ CaseInSensitiveString = "" }) },
	{ key = "c", mods = "LEADER", action = wezterm.action({ EmitEvent = "toggle-color-scheme" }) },
	{ key = "o", mods = "LEADER", action = wezterm.action({ EmitEvent = "save-output" }) },
}
config.mouse_bindings = {
	{
		event = { Down = { streak = 3, button = "Left" } },
		action = wezterm.action.SelectTextAtMouseCursor("SemanticZone"),
	},
	-- Scrolling with the mouse wheel.
	{
		event = { Down = { streak = 1, button = { WheelUp = 1 } } },
		mods = "NONE",
		-- action = wezterm.action.ScrollByPage(-0.1),
		action = wezterm.action.ScrollByLine(-3),
		alt_screen = false,
	},
	{
		event = { Down = { streak = 1, button = { WheelDown = 1 } } },
		mods = "NONE",
		-- action = wezterm.action.ScrollByPage(0.1),
		action = wezterm.action.ScrollByLine(3),
		alt_screen = false,
	},
	-- Zoom.
	{
		event = { Down = { streak = 1, button = { WheelUp = 1 } } },
		mods = "CTRL",
		action = wezterm.action.IncreaseFontSize,
	},
	{
		event = { Down = { streak = 1, button = { WheelDown = 1 } } },
		mods = "CTRL",
		action = wezterm.action.DecreaseFontSize,
	},
}

--- wezterm-cmdpicker ----------------------------------------------------------

local cmdpicker = wezterm.plugin.require("https://github.com/abidibo/wezterm-cmdpicker")
cmdpicker.apply_to_config(config, {
	key = "f",
	mods = "LEADER",
	title = "Command Palette",
})

return config
