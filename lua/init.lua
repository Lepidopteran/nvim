local vim = vim

vim.g.termguicolors = true
vim.o.sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"

local gh = function(x) return 'https://github.com/' .. x end

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
-- require("lazy").setup({
-- 	spec = {
-- 		{
-- 			"folke/which-key.nvim",
-- 			lazy = false,
-- 			opts = {
-- 				spec = {
-- 					{ "<C-s>", "<cmd>w<CR>",   desc = "Save File" },
-- 					{ "<esc>", "<cmd>noh<CR>", desc = "Clear Highlights" },
-- 					{
-- 						mode = { "n", "v" },
-- 						{ "<leader>d", '"+d', desc = "Cut to clipboard" },
-- 						{ "<leader>p", '"+p', desc = "Paste from clipboard" },
-- 						{ "<leader>x", '"+x', desc = "Cut to clipboard" },
-- 						{ "<leader>y", '"+y', desc = "Copy to clipboard" },
-- 					},
--
-- 					{ "p",          "P",                  desc = "Paste without yanking", mode = "x" },
-- 					{ "<leader>b",  group = "Buffers" },
-- 					{ "<leader>bc", "<cmd>bdelete<cr>",   desc = "Close Buffer" },
-- 					{ "<leader>bn", "<cmd>bnext<cr>",     desc = "Next Buffer" },
-- 					{ "<leader>bp", "<cmd>bprevious<cr>", desc = "Previous Buffer" },
-- 					{ "<leader>e",  group = "Filesystem" },
--
-- 					{
-- 						"<leader>ed",
-- 						function()
-- 							vim.ui.open(vim.fn.expand("%:p:h"))
-- 						end,
-- 						desc = "Open Current File Directory in Filesystem",
-- 					},
-- 					{
-- 						"<leader>ep",
-- 						function()
-- 							vim.ui.open(vim.fs.root(0, { ".git" }) or vim.fn.getcwd())
-- 						end,
-- 						desc = "Open Project Directory in Filesystem",
-- 					},
-- 					{
-- 						"<leader>bb",
-- 						group = "buffers",
-- 						expand = function()
-- 							return require("which-key.extras").expand.buf()
-- 						end,
-- 					},
-- 				},
-- 			},
-- 		},
-- 		{ import = "languages" },
-- 		{ import = "plugins" },
-- 		{ import = "editor" },
-- 	},
-- 	defaults = { lazy = true },
-- })

require("ui")

vim.pack.add({
	{ src = gh("nvim-mini/mini.icons") },
	{ src = gh("stevearc/oil.nvim") },
	{ src = gh("malewicz1337/oil-git.nvim") },
	{ src = gh("JezerM/oil-lsp-diagnostics.nvim") },
})

require("oil").setup({
	delete_to_trash = true,
	watch_for_changes = true,
	skip_confirm_for_simple_edits = true,
	lsp_file_methods = {
		autosave_changes = "unmodified",
	},
	float = {
		padding = 4,
		border = "rounded",
	},
})

vim.keymap.set("n", "<leader>eo", require("oil").open_float, { desc = "Open File Explorer", silent = true })

-- require("plugin-dev")
-- require("tools")
