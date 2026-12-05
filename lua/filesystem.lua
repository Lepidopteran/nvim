vim.pack.add({
	{ src = gh("stevearc/oil.nvim") },
	{ src = gh("malewicz1337/oil-git.nvim") },
	{ src = gh("JezerM/oil-lsp-diagnostics.nvim") },
}, { confirm = false })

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

-- Open current file directory in filesystem
vim.keymap.set("n", "<leader>ed", "", {
	silent = true,
	noremap = true,
	desc = "Open Current File Directory in Filesystem",
	callback = function()
		vim.ui.open(vim.fn.expand("%:p:h"))
	end,
})

-- Open project directory in filesystem
vim.keymap.set("n", "<leader>ep", "", {
	silent = true,
	noremap = true,
	desc = "Open Project Directory in Filesystem",
	callback = function()
		vim.ui.open(vim.fs.root(0, { ".git" }) or vim.fn.getcwd())
	end,
})
