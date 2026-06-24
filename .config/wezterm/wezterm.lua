local wezterm = require("wezterm")
local smart_splits = wezterm.plugin.require("https://github.com/mrjones2014/smart-splits.nvim")
local config = wezterm.config_builder()

-- GUI -------------------------------------------------------------------------

-- Allow undercurl etc.
config.term = "wezterm"

config.use_fancy_tab_bar = false
-- config.hide_tab_bar_if_only_one_tab = true

local function make_tab_bar_colors(p)
	return {
		background = p.bg,
		active_tab = {
            bg_color = p.active_bg, 
            fg_color = p.active_fg
        },
		inactive_tab = { 
            bg_color = p.inactive_bg, 
            fg_color = p.inactive_fg
        },
		inactive_tab_hover = { 
            bg_color = p.hover_bg, 
            fg_color = p.hover_fg, 
            italic = true
        },
		new_tab = { 
            bg_color = p.inactive_bg,
            fg_color = p.inactive_fg,
        },
		new_tab_hover = {
            bg_color = p.hover_bg, 
            fg_color = p.hover_fg, 
            italic = true
        },
	}
end

local SCHEMES = {
	dark = {
		color_scheme = "SpaceGray Eighties",
		colors = {
			foreground = "#cccccc",
			background = "#1f1f1f",
			scrollbar_thumb = "#444444",

			tab_bar = make_tab_bar_colors({
				bg          = "#252526",  -- editorGroupHeader.tabsBackground
                active_bg   = "#1e1e1e",  -- tab.activeBackground
                active_fg   = "#ffffff",  -- tab.activeForeground
                inactive_bg = "#2d2d2d",  -- tab.inactiveBackground
                inactive_fg = "#969696",  -- tab.inactiveForeground (+/- == rgba(255,255,255,0.5) on #2d2d2d)
                hover_bg    = "#383838",  -- tab.hoverBackground
                hover_fg    = "#cccccc",  -- tab.hoverForeground
			}),
		},
	},
	light = {
		color_scheme = "AtomOneLight",
		colors = {
			foreground = "#000000",
			background = "#ffffff",
			scrollbar_thumb = "#444444",

			tab_bar = make_tab_bar_colors({
				    bg          = "#f3f3f3",  -- editorGroupHeader.tabsBackground
                    active_bg   = "#ffffff",  -- tab.activeBackground
                    active_fg   = "#333333",  -- tab.activeForeground
                    inactive_bg = "#ececec",  -- tab.inactiveBackground
                    inactive_fg = "#6b6b6b",  -- tab.inactiveForeground (+/- == rgba(51,51,51,0.7) on #ececec)
                    hover_bg    = "#e0e0e0",  -- tab.hoverBackground (interpolated)
                    hover_fg    = "#333333",  -- tab.hoverForeground
			}),
		},
	},
}

local function scheme_for_appearance(appearance)
	if appearance:find("Dark") then
		return SCHEMES.dark
	else
		return SCHEMES.light
	end
end

wezterm.on("window-config-reloaded", function(window, _pane)
	local overrides = window:get_config_overrides() or {}
	local scheme = scheme_for_appearance(window:get_appearance())

	if overrides.color_scheme ~= scheme.color_scheme then
		overrides.color_scheme = scheme.color_scheme
		overrides.colors = scheme.colors
		window:set_config_overrides(overrides)
	end
end)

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

	local should_enable_scrollbar = dimensions.scrollback_rows > dimensions.viewport_rows
		and not pane:is_alt_screen_active()

	-- If-else necessary to prevent infinite loop of window-config-reloaded events.
	if overrides.enable_scroll_bar ~= should_enable_scrollbar then
		overrides.enable_scroll_bar = should_enable_scrollbar
		window:set_config_overrides(overrides)
	end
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
