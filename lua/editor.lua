vim.pack.add({
	{ src = gh("RRethy/vim-illuminate") },
	{ src = gh("nvim-mini/mini.surround") },
	{ src = gh("lukas-reineke/indent-blankline.nvim") },
	{ src = gh("windwp/nvim-autopairs") },
	{ src = gh("windwp/nvim-ts-autotag") },
	{ src = gh("HiPhish/rainbow-delimiters.nvim") },
}, { confirm = false })

require("mini.surround").setup()
require("nvim-autopairs").setup({})
require("ibl").setup({
	exclude = {
		filetypes = {
			"dashboard",
		},
	},
})

require("nvim-ts-autotag").setup({
	opts = {
		enable_close = true,
		enable_rename = true,
		enable_close_on_slash = false,
	},
})
