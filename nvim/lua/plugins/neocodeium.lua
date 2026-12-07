local neocodeium = require("neocodeium")
-- Setup the plugin with basic defaults
neocodeium.setup({
	-- Optional: Disable in certain prompt types or filetypes
	-- enabled = false,
	filetypes = {
		TelescopePrompt = false,
		["dap-repl"] = false,
	},
})
vim.keymap.set("i", "<A-f>", neocodeium.accept)
