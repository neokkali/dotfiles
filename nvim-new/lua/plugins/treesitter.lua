local treesitter = require("nvim-treesitter")

-- local augroup = vim.api.nvim_create_augroup("treesitter", { clear = true })
--
-- vim.api.nvim_create_autocmd("PackChanged", {
-- 	group = augroup,
-- 	pattern = { "nvim-treesitter" },
-- 	callback = function(event)
-- 		vim.notify("Updating treesitter parsers", vim.log.levels.INFO)
-- 		ts.update(nil, { summary = true }):wait(30 * 1000)
-- 	end,
-- })
-- import nvim-ts-autotag plugin
local nvim_ts_autotag = require("nvim-ts-autotag")

-- -- configure treesitter
-- treesitter.setup({ -- enable syntax highlighting
-- 	highlight = {
-- 		enable = true,
-- 		additional_vim_regex_highlighting = false,
--
-- 		disable = function(_, buf)
-- 			local max_filesize = 100 * 1024
--
-- 			local ok, size = pcall(vim.api.nvim_buf_get_offset, buf, vim.api.nvim_buf_line_count(buf))
--
-- 			return ok and size > max_filesize
-- 		end,
-- 	},
-- 	-- enable indentation
-- 	indent = { enable = true },
-- 	-- enable autotagging (w/ nvim-ts-autotag plugin)
-- 	-- Removed from new update
-- 	-- autotag = {
-- 	-- 	enable = true,
-- 	-- },
-- 	-- ensure these language parsers are installed
-- 	incremental_selection = {
-- 		enable = true,
-- 		keymaps = {
-- 			init_selection = "<C-space>",
-- 			node_incremental = "<C-space>",
-- 			scope_incremental = false,
-- 			node_decremental = "<bs>",
-- 		},
-- 	},
-- })

local ensure_installed = {
	"json",
	"javascript",
	"typescript",
	"tsx",
	"go",
	"yaml",
	"lua",
	"html",
	"css",
	"prisma",
	"python",
	"svelte",
	"bash",
	"dockerfile",
	"gitignore",
}

treesitter.install(ensure_installed)

vim.o.foldmethod = "manual"
vim.o.foldexpr = "nvim_treesitter#foldexpr()"
vim.o.foldlevel = 99

vim.api.nvim_create_autocmd("FileType", {
	pattern = "*",
	callback = function(args)
		local buf = args.buf
		local ft = vim.bo[buf].filetype

		local lang = vim.treesitter.language.get_lang(ft)
		if not lang then
			return
		end

		local ok_add = pcall(vim.treesitter.language.add, lang)
		if not ok_add then
			return
		end

		pcall(vim.treesitter.start, buf, lang)
		vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
	end,
})

nvim_ts_autotag.setup({
	opts = {
		enable_close = true,
		enable_rename = true,
		enable_close_on_slash = true,
	},
})

vim.keymap.set("v", "<leader>z", ":normal! za<CR>", { desc = "Fold selected lines", noremap = true, silent = true })
vim.keymap.set("v", "<leader>za", "za", { desc = "Folding lines", noremap = true, silent = true })
