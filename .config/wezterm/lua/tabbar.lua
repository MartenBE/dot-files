-- https://rashil2000.me/blogs/tune-wezterm

local wezterm = require("wezterm")
local colors = require("lua.colors")

local POWERLINE_SYMBOLS = {
	divider_left_full = "", -- nf-pl-left_hard_divider
	divider_left_half = "", -- nf-pl-left_soft_divider
	divider_right_full = "", -- nf-pl-right_hard_divider
	divider_right_half = "", -- nf-pl-right_soft_divider
}

local FILE_SYMBOLS = {
	alternate_file = "⮂",
}

-- https://github.com/michaelbrusegard/tabline.wez/blob/main/plugin/tabline/components/tab/process.lua
local PROCESS_TO_ICON = {
	["air"] = wezterm.nerdfonts.md_language_go,
	["apt"] = wezterm.nerdfonts.dev_debian,
	["bacon"] = wezterm.nerdfonts.dev_rust,
	["bash"] = wezterm.nerdfonts.cod_terminal_bash,
	["bat"] = wezterm.nerdfonts.md_bat,
	["btm"] = wezterm.nerdfonts.md_chart_donut_variant,
	["btop"] = wezterm.nerdfonts.md_chart_areaspline,
	["btop4win++"] = wezterm.nerdfonts.md_chart_areaspline,
	["bun"] = wezterm.nerdfonts.md_hamburger,
	["cargo"] = wezterm.nerdfonts.dev_rust,
	["chezmoi"] = wezterm.nerdfonts.md_home_plus_outline,
	["cmd.exe"] = wezterm.nerdfonts.md_console_line,
	["curl"] = wezterm.nerdfonts.md_protocol,
	["debug"] = wezterm.nerdfonts.cod_debug,
	-- ["default"] = wezterm.nerdfonts.md_application,
	["docker"] = wezterm.nerdfonts.md_docker,
	["docker-compose"] = wezterm.nerdfonts.md_docker,
	["dpkg"] = wezterm.nerdfonts.dev_debian,
	["fish"] = wezterm.nerdfonts.md_fish,
	["gh"] = wezterm.nerdfonts.dev_github_badge,
	["git"] = wezterm.nerdfonts.dev_git,
	["go"] = wezterm.nerdfonts.md_language_go,
	["htop"] = wezterm.nerdfonts.md_chart_areaspline,
	["kubectl"] = wezterm.nerdfonts.md_docker,
	["kuberlr"] = wezterm.nerdfonts.md_docker,
	["lazydocker"] = wezterm.nerdfonts.md_docker,
	["lazygit"] = wezterm.nerdfonts.cod_github,
	["lua"] = wezterm.nerdfonts.seti_lua,
	["make"] = wezterm.nerdfonts.seti_makefile,
	["nano"] = wezterm.nerdfonts.dev_nano,
	["nix"] = wezterm.nerdfonts.linux_nixos,
	["node"] = wezterm.nerdfonts.md_nodejs,
	["npm"] = wezterm.nerdfonts.md_npm,
	["nvim"] = wezterm.nerdfonts.custom_neovim,
	["nvtop"] = wezterm.nerdfonts.md_expansion_card,
	["pacman"] = wezterm.nerdfonts.md_pac_man,
	["paru"] = wezterm.nerdfonts.md_pac_man,
	["pnpm"] = wezterm.nerdfonts.md_npm,
	["postgresql"] = wezterm.nerdfonts.dev_postgresql,
	["powershell.exe"] = wezterm.nerdfonts.md_console,
	["psql"] = wezterm.nerdfonts.dev_postgresql,
	["pwsh.exe"] = wezterm.nerdfonts.md_console,
	["python"] = wezterm.nerdfonts.dev_python,
	["rpm"] = wezterm.nerdfonts.dev_redhat,
	["redis"] = wezterm.nerdfonts.dev_redis,
	["ruby"] = wezterm.nerdfonts.cod_ruby,
	["rust"] = wezterm.nerdfonts.dev_rust,
	["serial"] = wezterm.nerdfonts.md_serial_port,
	["ssh"] = wezterm.nerdfonts.md_ssh,
	["sudo"] = wezterm.nerdfonts.fa_hashtag,
	["tls"] = wezterm.nerdfonts.md_power_socket,
	["top"] = wezterm.nerdfonts.md_monitor_dashboard,
	["topgrade"] = wezterm.nerdfonts.md_rocket_launch,
	["unix"] = wezterm.nerdfonts.md_bash,
	["valkey"] = wezterm.nerdfonts.dev_redis,
	["vim"] = wezterm.nerdfonts.dev_vim,
	["wget"] = wezterm.nerdfonts.md_arrow_down_box,
	["yarn"] = wezterm.nerdfonts.seti_yarn,
	["yay"] = wezterm.nerdfonts.md_pac_man,
	["yazi"] = wezterm.nerdfonts.md_duck,
	["yum"] = wezterm.nerdfonts.dev_redhat,
	["zsh"] = wezterm.nerdfonts.dev_terminal,
}

local function tab_icon(process_name)
	local icon_info = PROCESS_TO_ICON[process_name]

	if icon_info then
		return icon_info
	end

	return nil
end

local function tab_title(tab_info)
	local title = tab_info.tab_title

	if title and #title > 0 then
		return title
	end

	return tab_info.active_pane.title
end

local function make_tab_bar_style(scheme)
	local text = "+ "
	local left_edge_text = POWERLINE_SYMBOLS.divider_left_full
	local right_edge_text = POWERLINE_SYMBOLS.divider_left_full

	local tab_bar_background = scheme.colors.tab_bar.background
	local inactive_foreground = scheme.tabs.inactive.fg
	local inactive_background = scheme.tabs.inactive.bg
	local hover_foreground = inactive_foreground
	local hover_background = inactive_background

	return {
		new_tab = wezterm.format({
			{ Background = { Color = inactive_background } },
			{ Foreground = { Color = inactive_background } },
			{ Text = left_edge_text },
			{ Background = { Color = inactive_background } },
			{ Foreground = { Color = inactive_foreground } },
			{ Text = text },
			{ Background = { Color = tab_bar_background } },
			{ Foreground = { Color = inactive_background } },
			{ Text = right_edge_text },
		}),
		new_tab_hover = wezterm.format({
			{ Background = { Color = hover_background } },
			{ Foreground = { Color = hover_background } },
			{ Text = left_edge_text },
			{ Background = { Color = hover_background } },
			{ Foreground = { Color = hover_foreground } },
			{ Text = text },
			{ Background = { Color = tab_bar_background } },
			{ Foreground = { Color = hover_background } },
			{ Text = right_edge_text },
		}),
	}
end

--------------------------------------------------------------------------------

local M = {}

function M.apply_to_config(config)
	config.use_fancy_tab_bar = false
    config.tab_and_split_indices_are_zero_based = false

	-- Similar to lualine config for neovim.
	wezterm.on("format-tab-title", function(tab, tabs, panes, _config, hover, max_width)
		local left_edge_text = POWERLINE_SYMBOLS.divider_left_full
		local right_edge_text = POWERLINE_SYMBOLS.divider_left_full

		local title = tab_title(tab)
		local icon = tab_icon(title)
        local tab_index_for_user_interaction = tab.tab_index
        if not config.tab_and_split_indices_are_zero_based then
            tab_index_for_user_interaction = tab_index_for_user_interaction + 1
        end

		local text = " "
		if tab.is_last_active then
			text = text .. FILE_SYMBOLS.alternate_file .. " "
		end
		text = text .. tab_index_for_user_interaction .. " "
		if icon then
			text = text .. icon .. " "
		end
		text = text .. title .. " "
		-- Ensure that the titles fit in the available space,
		-- and that we have room for the edges.
		text = wezterm.truncate_right(text, max_width - 2)

		local scheme = colors.current_scheme()
		local tab_background = scheme.tabs.inactive.bg
		local tab_foreground = scheme.tabs.inactive.fg
		local left_edge_background = tab_background
		local left_edge_foreground = tab_background
		local right_edge_background = tab_background
		local right_edge_foreground = tab_background

		if tab.is_active then
			tab_background = scheme.tabs.active.bg
			tab_foreground = scheme.tabs.active.fg
			left_edge_background = scheme.tabs.active.bg
			right_edge_foreground = scheme.tabs.active.bg
		elseif hover then
			-- tab_background = scheme.tabs.inactive_hover.bg
			-- tab_foreground = scheme.tabs.inactive_hover.fg
			-- left_edge_background = scheme.tabs.inactive_hover.bg
			-- right_edge_foreground = scheme.tabs.inactive_hover.bg
		end

		if tab.tab_index == 0 then
			left_edge_text = ""
		end

		return {
			{ Background = { Color = left_edge_background } },
			{ Foreground = { Color = left_edge_foreground } },
			{ Text = left_edge_text },
			{ Background = { Color = tab_background } },
			{ Foreground = { Color = tab_foreground } },
			{ Text = text },
			{ Background = { Color = right_edge_background } },
			{ Foreground = { Color = right_edge_foreground } },
			{ Text = right_edge_text },
		}
	end)

	config.tab_bar_style = make_tab_bar_style(colors.current_scheme())
    config.tab_max_width = 32
end

return M
