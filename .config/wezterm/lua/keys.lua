local wezterm = require("wezterm")

local M = {}

function M.apply_to_config(config)
	-- # TODO: learn more about QuickSelect and how to use it. https://wezterm.org/quickselect.html.

	config.disable_default_key_bindings = true
	config.leader = { key = " ", mods = "SHIFT" }

	-- Sticky mode: stays active until Esc/q, or until a key not in the table is
	-- pressed (that key is then handled normally, so you can just start typing).
	-- https://wezterm.org/config/key-tables.html
	local scroll_mode = { name = "scroll", one_shot = false, until_unknown = true }
	local exit_scroll_mode = wezterm.action.Multiple({
		wezterm.action.ScrollToBottom,
		wezterm.action.PopKeyTable,
	})
	config.key_tables = {
		scroll = {
			{ key = "[", action = wezterm.action.ScrollToPrompt(-1) },
			{ key = "]", action = wezterm.action.ScrollToPrompt(1) },
			{ key = "k", action = wezterm.action.ScrollByLine(-1) },
			{ key = "j", action = wezterm.action.ScrollByLine(1) },
			{ key = "u", action = wezterm.action.ScrollByPage(-0.5) },
			{ key = "d", action = wezterm.action.ScrollByPage(0.5) },
			{ key = "b", action = wezterm.action.ScrollByPage(-1) },
			{ key = "f", action = wezterm.action.ScrollByPage(1) },
			{ key = "g", action = wezterm.action.ScrollToTop },
			{ key = "G", mods = "SHIFT", action = wezterm.action.ScrollToBottom },
			{ key = "Escape", action = exit_scroll_mode },
			{ key = "q", action = exit_scroll_mode },
		},
	}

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
		{ key = "z", mods = "LEADER", action = wezterm.action.TogglePaneZoomState },

		-- Resize font
		{ key = "+", mods = "CTRL", action = wezterm.action.IncreaseFontSize },
		{ key = "-", mods = "CTRL", action = wezterm.action.DecreaseFontSize },
		{ key = "0", mods = "CTRL", action = wezterm.action.ResetFontSize },

		-- Scroll
		{
			key = "[",
			mods = "LEADER",
			action = wezterm.action.Multiple({
				wezterm.action.ScrollToPrompt(-1),
				wezterm.action.ActivateKeyTable(scroll_mode),
			}),
		},
		{
			key = "]",
			mods = "LEADER",
			action = wezterm.action.Multiple({
				wezterm.action.ScrollToPrompt(1),
				wezterm.action.ActivateKeyTable(scroll_mode),
			}),
		},
		{
			key = "b",
			mods = "LEADER",
			action = wezterm.action.Multiple({
				wezterm.action.ScrollByPage(-1),
				wezterm.action.ActivateKeyTable(scroll_mode),
			}),
		},
		{
			key = "f",
			mods = "LEADER",
			action = wezterm.action.Multiple({
				wezterm.action.ScrollByPage(1),
				wezterm.action.ActivateKeyTable(scroll_mode),
			}),
		},
		{
			key = "u",
			mods = "LEADER",
			action = wezterm.action.Multiple({
				wezterm.action.ScrollByPage(-0.5),
				wezterm.action.ActivateKeyTable(scroll_mode),
			}),
		},
		{
			key = "d",
			mods = "LEADER",
			action = wezterm.action.Multiple({
				wezterm.action.ScrollByPage(0.5),
				wezterm.action.ActivateKeyTable(scroll_mode),
			}),
		},
        {
			key = "G",
			mods = "LEADER|SHIFT",
			action = wezterm.action.Multiple({
				wezterm.action.ScrollToTop,
				wezterm.action.ActivateKeyTable(scroll_mode),
			}),
		},
        {
			key = "g",
			mods = "LEADER",
			action = wezterm.action.Multiple({
				wezterm.action.ScrollToBottom,
				wezterm.action.ActivateKeyTable(scroll_mode),
			}),
		},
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
		{ key = "a", mods = "LEADER", action = wezterm.action.ShowLauncherArgs({ flags = "FUZZY|TABS" }) },

		-- Other
		{ key = "F1", mods = "LEADER", action = wezterm.action.ActivateCommandPalette },
		{ key = "r", mods = "LEADER", action = wezterm.action.ReloadConfiguration },
		{ key = "i", mods = "LEADER", action = wezterm.action.CharSelect },
		{ key = "/", mods = "LEADER", action = wezterm.action.Search({ CaseInSensitiveString = "" }) },
		{ key = "c", mods = "LEADER", action = wezterm.action.ActivateCopyMode },
	}
end

return M
