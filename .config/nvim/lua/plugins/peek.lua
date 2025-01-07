-- https://www.npmjs.com/package/deno
--
-- ```bash
-- sudo dnf install gtk3 gtk4 webkit2gtk4.0 webkit2gtk4.1 webkitgtk6.0`
-- sudo npm install -g deno
-- rm -rf ~/.local/share/nvim/lazy/peek.nvim
-- ```
--

return {
	"toppair/peek.nvim",
	event = { "VeryLazy" },
	build = "deno task --quiet build:fast",
	keys = {
		{
			"<leader>md",
			function()
				local peek = require("peek")
				if peek.is_open() then
					peek.close()
				else
					peek.open()
				end
			end,
			desc = "Markdown Preview",
		},
	},
	opts = {
		app = { "firefox", "--new-window" },
	},
}
