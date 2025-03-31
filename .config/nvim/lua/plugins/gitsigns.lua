return {
	"lewis6991/gitsigns.nvim",
    lazy=false, -- Necessary, or the plugin won't start at boot: https://github.com/lewis6991/gitsigns.nvim/pull/809
	opts = {
        -- Necessary to load the plugin: https://lazy.folke.io/developers
    },
	keys = {
		{ "gbb", ":Gitsigns blame<cr>", { mode = "n", desc = "Git blame" } },
		{ "gbl", ":Gitsigns blame_line<cr>", { mode = "n", desc = "Git blame (line)" } },
	},
}
