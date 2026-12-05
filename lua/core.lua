vim.g.termguicolors = true
vim.o.sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"

gh = function(x) return 'https://github.com/' .. x end

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

vim.pack.add({
	-- UI
	{ src = gh("rebelot/kanagawa.nvim")},
	{ src = gh ("nvim-lualine/lualine.nvim")},
	{ src = gh ("j-hui/fidget.nvim")},

	-- File Management
	{ src = gh("nvim-mini/mini.icons") },
	{ src = gh("stevearc/oil.nvim") },
	{ src = gh("malewicz1337/oil-git.nvim") },
	{ src = gh("JezerM/oil-lsp-diagnostics.nvim") },

	-- Formatting
	{ src = gh("stevearc/conform.nvim")},

	-- LSP
	{ src = gh("neovim/nvim-lspconfig") },

	-- Tools
	{ src = gh("mason-org/mason-lspconfig.nvim" )},
	{ src = gh("mason-org/mason.nvim") },
}, { confirm = false })

require("mason").setup({})
require("mason-lspconfig").setup(require("configs.mason_lsp"))

vim.cmd("colorscheme kanagawa")

require("lualine").setup({
	sections = {
		lualine_x = { "overseer" },
	},
})

require("fidget").setup({})

require("oil").setup(require("configs.oil"))
require("conform").setup(require("configs.conform"))

vim.keymap.set("n", "<leader>eo", require("oil").open_float, { desc = "Open File Explorer", silent = true })

