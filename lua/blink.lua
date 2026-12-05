vim.pack.add({
	{ src = gh("saghen/blink.lib") },
	{ src = gh("saghen/blink.cmp") },
	{ src = gh("rafamadriz/friendly-snippets") },
}, { confirm = false })

local cmp = require("blink.cmp")

cmp.build()
cmp.setup({
	keymap = {
		preset = "enter",
		["<C-k>"] = { "select_prev", "fallback" },
		["<C-j>"] = { "select_next", "fallback" },
	},
	sources = {
		default = { "lsp", "path", "snippets", "buffer" },
	},
	completion = {
		list = {
			selection = { preselect = false, auto_insert = false },
		},
	},
	fuzzy = { implementation = "prefer_rust_with_warning" },
})
