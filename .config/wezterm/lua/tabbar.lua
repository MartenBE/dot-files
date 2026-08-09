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

    -- Similar to lualine config for neovim.
    wezterm.on('format-tab-title', function(tab, tabs, panes, _config, hover, max_width)
        local left_edge_text = POWERLINE_SYMBOLS.divider_left_full
        local right_edge_text = POWERLINE_SYMBOLS.divider_left_full
        
        local text = " "
        if tab.is_last_active then
            text = text .. FILE_SYMBOLS.alternate_file .. " "
        end
        text = text .. tab.tab_index .. " " .. tab_title(tab) .. " "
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
    end
    )

    config.tab_bar_style = make_tab_bar_style(colors.current_scheme())

end

return M
