local wezterm = require("wezterm")
local smart_splits = wezterm.plugin.require("https://github.com/mrjones2014/smart-splits.nvim")
local config = wezterm.config_builder()

-- GUI --------------------------------------------------------------------------

local light_theme = "AtomOneLight"
local light_colors = {
	foreground = "#000000",
	background = "#ffffff",
}
local dark_theme = "SpaceGray Eighties"
local dark_colors = {
	-- https://github.com/igorkulman/wezterm-vscode-theme/blob/main/vscode.toml
	foreground = "#cccccc",
	background = "#1f1f1f",
}

config.color_scheme = dark_theme
config.colors = dark_colors

-- config.font_size = 12.0
-- config.font = wezterm.font("JetBrains Mono")

config.font_size = 12.5
config.font = wezterm.font("Fira Code")
config.underline_position = "200%"
config.underline_thickness = "200%"

config.enable_scroll_bar = true
config.window_padding = {
	left = 0,
	right = 0,
	top = 0,
	bottom = 0,
}

-- https://github.com/wez/wezterm/issues/6334
-- https://blurbusters.com/faq/benefits-of-frame-rate-above-refresh-rate/#:~:text=Running%20at%20frame%20rates%20much,%2Dbuffered%20modes%2C%20etc
config.max_fps = 120

-- Functions --------------------------------------------------------------------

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

wezterm.on("save-output", function(window, pane)
	local zones = pane:get_semantic_zones()
	local i = #zones
	local last_index = nil
	while i > 0 and not last_index do
		if zones[i].semantic_type == "Output" then
			last_index = i
		end
		i = i - 1
	end

	if not last_index then
		local err_msg = "No output found in the current pane."
		wezterm.log_error(err_msg)
		window:toast_notification("Error", err_msg)
		return
	end

	local latest_output_zone = zones[last_index]
	local latest_output_text = pane:get_text_from_semantic_zone(latest_output_zone)
	local latest_input_zone = zones[last_index - 1]
	local latest_input_text
	if latest_input_zone then
		latest_input_text = pane:get_text_from_semantic_zone(latest_input_zone)
	else
		latest_input_text = "[No input found]"
	end

	local text = latest_input_text .. "\n\n" .. latest_output_text

	local cwd_uri = pane:get_current_working_dir()
	if not cwd_uri or cwd_uri.scheme ~= "file" then
		local err_msg = "Failed to get current working directory. URI: " .. tostring(cwd_uri)
		wezterm.log_error(err_msg)
		window:toast_notification("Error", err_msg)
		return
	end

	local output_file_path = cwd_uri.file_path .. "/wezterm-output-" .. os.date("%Y%m%d-%H%M%S") .. ".log"
	local output_file, err = io.open(output_file_path, "w")
	if not output_file then
		local err_msg = "Failed to open file " .. output_file_path .. " for writing: " .. err
		wezterm.log_error(err_msg)
		window:toast_notification("Error", err_msg)
		return
	end

	output_file:write(text)
	output_file:flush()
	output_file:close()

	local info_msg = "Wrote output to file: " .. output_file_path
	wezterm.log_info(info_msg)
	window:toast_notification("Info", info_msg, tostring(cwd_uri), 5000)
end)

-- Smart splits (neovim) --------------------------------------------------------

smart_splits.apply_to_config(config)

-- Keys -------------------------------------------------------------------------

config.disable_default_key_bindings = true
config.leader = { key = "a", mods = "CTRL" }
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
	{ key = "c", mods = "LEADER", action = wezterm.action({ CloseCurrentPane = { confirm = true } }) },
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
	{ key = "b", mods = "LEADER", action = wezterm.action.ScrollByPage(1) },
	{ key = "f", mods = "LEADER", action = wezterm.action.ScrollByPage(-1) },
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
	{ key = "r", mods = "LEADER", action = wezterm.action.ReloadConfiguration },
	{ key = "i", mods = "LEADER", action = wezterm.action.CharSelect },
	{ key = "/", mods = "LEADER", action = wezterm.action.Search({ CaseInSensitiveString = "" }) },
	{ key = "-", mods = "LEADER", action = wezterm.action({ EmitEvent = "toggle-color-scheme" }) },
	{ key = "o", mods = "LEADER", action = wezterm.action({ EmitEvent = "save-output" }) },
}
config.mouse_bindings = {
	{
		event = { Down = { streak = 3, button = "Left" } },
		action = wezterm.action.SelectTextAtMouseCursor("SemanticZone"),
	},
}

return config
