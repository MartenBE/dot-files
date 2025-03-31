return {
	"RRethy/vim-illuminate",
	config = function() -- Just using opts = {} doesn't work, see https://github.com/RRethy/vim-illuminate/pull/213
		require("illuminate").configure({
            -- Necessary to load the plugin: https://lazy.folke.io/developers
		})
	end,
}
