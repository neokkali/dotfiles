local nvimtree = require("nvim-tree")
local api = require("nvim-tree.api")

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

local function my_on_attach(bufnr)
	local function opts(desc)
		return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
	end

	-- Default mappings
	api.config.mappings.default_on_attach(bufnr)

	-- Override Enter to open in a new tab
	vim.keymap.set({ "i", "n" }, "t", api.node.open.tab, opts("Open: New Tab"))
end

nvimtree.setup({

	on_attach = my_on_attach,
	view = { width = 40 },
	renderer = {
		indent_markers = { enable = true },
		icons = {
			web_devicons = {
				file = {
					enable = true,
					color = true,
				},
				folder = {
					enable = false, -- Disable devicons for folders to use the custom VS Code layout below
				},
			},
			glyphs = {
				default = "",
				symlink = "",
				bookmark = "  ",
				modified = "●",
				folder = {
					arrow_closed = "", -- VS Code style chevron right
					arrow_open = "", -- VS Code style chevron down
					default = "",
					open = "",
					empty = "",
					empty_open = "",
					symlink = "",
					symlink_open = "",
				},
				git = {
					unstaged = "✗",
					staged = "✓",
					unmerged = "",
					renamed = "➜",
					untracked = "★",
					deleted = "",
					ignored = "◌",
				},
			},
		},
	},
	actions = {
		open_file = { window_picker = { enable = true }, quit_on_open = false },
	},
	filters = { custom = { ".DS_Store" } },
	git = { enable = false, ignore = false },
})

vim.keymap.set("n", "<leader>ee", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle file explorer" })
vim.keymap.set("n", "<leader>ef", "<cmd>NvimTreeFindFileToggle<CR>", { desc = "Toggle file explorer on current file" })
vim.keymap.set("n", "<leader>ec", "<cmd>NvimTreeCollapse<CR>", { desc = "Collapse file explorer" })
vim.keymap.set("n", "<leader>er", "<cmd>NvimTreeRefresh<CR>", { desc = "Refresh file explorer" })
