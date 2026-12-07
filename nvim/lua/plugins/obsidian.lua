local obsidian = require("obsidian")
obsidian.setup({
	completion = {
		nvim_cmp = true,
		min_chars = 2,
	},
	workspaces = {
		{
			name = "personal",
			path = "~/Documents/obsidian/personal",
		},
		{
			name = "work",
			path = "~/Documents/obsidian/work",
		},
	},
})
