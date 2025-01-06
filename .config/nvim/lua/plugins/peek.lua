-- https://www.npmjs.com/package/deno
-- `sudo npm install -g deno`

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
