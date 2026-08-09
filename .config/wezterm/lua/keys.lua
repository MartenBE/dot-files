local wezterm = require("wezterm")

local M = {}

function M.apply_to_config(config)
	-- # TODO: learn more about QuickSelect and how to use it. https://wezterm.org/quickselect.html.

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
		-- {
		-- 	key = "r",
		-- 	mods = "LEADER",
		-- 	action = wezterm.action.SendString('\x03\x15exec "${SHELL}" # Restarting current shell.\n'),
		-- }, -- 0x03 = Ctrl-C, 0x15 = Ctrl-U.
        { key = "r", mods = "LEADER", action = wezterm.action.ReloadConfiguration, },
		{ key = "i", mods = "LEADER", action = wezterm.action.CharSelect },
		{ key = "/", mods = "LEADER", action = wezterm.action.Search({ CaseInSensitiveString = "" }) },
		{ key = "o", mods = "LEADER", action = wezterm.action({ EmitEvent = "save-output" }) },
	}
end

return M
