local vim = vim

vim.g.termguicolors = true
vim.o.sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"

local gh = function(x) return 'https://github.com/' .. x end

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Save file
vim.keymap.set('n', '<C-s>', '<cmd>w<CR>', { silent = true, noremap = true, desc = 'Save File' })

-- Clear highlights
vim.keymap.set('n', '<esc>', '<cmd>noh<CR>', { silent = true, noremap = true, desc = 'Clear Highlights' })

-- Clipboard operations (Normal + Visual mode)
vim.keymap.set('n', '<leader>d', '"+d', { silent = true, noremap = true, desc = 'Cut to clipboard' })
vim.keymap.set('n', '<leader>p', '"+p', { silent = true, noremap = true, desc = 'Paste from clipboard' })
vim.keymap.set('n', '<leader>x', '"+x', { silent = true, noremap = true, desc = 'Cut to clipboard' })
vim.keymap.set('n', '<leader>y', '"+y', { silent = true, noremap = true, desc = 'Copy to clipboard' })

-- Clipboard operations (Visual mode only)
vim.keymap.set('v', '<leader>d', '"+d', { silent = true, noremap = true, desc = 'Cut to clipboard' })
vim.keymap.set('v', '<leader>p', '"+p', { silent = true, noremap = true, desc = 'Paste from clipboard' })
vim.keymap.set('v', '<leader>x', '"+x', { silent = true, noremap = true, desc = 'Cut to clipboard' })
vim.keymap.set('v', '<leader>y', '"+y', { silent = true, noremap = true, desc = 'Copy to clipboard' })

-- Paste without yanking (Visual mode)
vim.keymap.set('x', 'p', 'P', { silent = true, noremap = true, desc = 'Paste without yanking' })

-- Buffers group (header)
vim.keymap.set('n', '<leader>b', '', { silent = true, noremap = true, desc = 'Buffers' })

-- Buffer commands
vim.keymap.set('n', '<leader>bc', '<cmd>bdelete<cr>', { silent = true, noremap = true, desc = 'Close Buffer' })
vim.keymap.set('n', '<leader>bn', '<cmd>bnext<cr>', { silent = true, noremap = true, desc = 'Next Buffer' })
vim.keymap.set('n', '<leader>bp', '<cmd>bprevious<cr>', { silent = true, noremap = true, desc = 'Previous Buffer' })

-- Filesystem group (header)
vim.keymap.set('n', '<leader>e', '', { silent = true, noremap = true, desc = 'Filesystem' })

-- Open current file directory in filesystem
vim.keymap.set('n', '<leader>ed', '', { 
	silent = true, 
	noremap = true, 
	desc = 'Open Current File Directory in Filesystem',
	callback = function()
		vim.ui.open(vim.fn.expand('%:p:h'))
	end
})

-- Open project directory in filesystem
vim.keymap.set('n', '<leader>ep', '', {
	silent = true, 
	noremap = true, 
	desc = 'Open Project Directory in Filesystem',
	callback = function()
		vim.ui.open(vim.fs.root(0, { '.git' }) or vim.fn.getcwd())
	end
})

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

	-- Search
	{ src = gh("ibhagwan/fzf-lua") },

	-- LSP
	{ src = gh("neovim/nvim-lspconfig") },

	-- Tools
	{ src = gh("mason-org/mason-lspconfig.nvim" )},
	{ src = gh("mason-org/mason.nvim") },
})

require("mason").setup({})
require("mason-lspconfig").setup(require("configs.mason_lsp"))

vim.cmd("colorscheme kanagawa")

vim.pack.add({
	{ src = gh("saghen/blink.lib") },
	{ src = gh("saghen/blink.cmp") },
})

local cmp = require('blink.cmp')

cmp.build():pwait()
cmp.setup()

require("lualine").setup({
	sections = {
		lualine_x = { "overseer" },
	},
})

require("fidget").setup({})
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

vim.keymap.set('n', '<leader>f', '', { silent = true, noremap = true, desc = 'Search' })
vim.keymap.set('n', '<leader>ff', '<cmd>FzfLua files<CR>', { silent = true, noremap = true, desc = 'Find Files' })
vim.keymap.set('n', '<leader>fg', '<cmd>FzfLua live_grep<CR>', { silent = true, noremap = true, desc = 'Live Grep' })
vim.keymap.set('n', '<leader>fb', '<cmd>FzfLua buffers<CR>', { silent = true, noremap = true, desc = 'Buffers' })
vim.keymap.set('n', '<leader>fo', '<cmd>FzfLua oldfiles<CR>', { silent = true, noremap = true, desc = 'Old Files' })
vim.keymap.set('n', '<leader>fm', '<cmd>FzfLua marks<CR>', { silent = true, noremap = true, desc = 'Marks' })
vim.keymap.set('n', '<leader>fz', '<cmd>FzfLua zoxide<CR>', { silent = true, noremap = true, desc = 'Zoxide' })

vim.keymap.set('n', '<leader>fS', '', { silent = true, noremap = true, desc = 'Symbols' })
vim.keymap.set('n', '<leader>fSd', '<cmd>FzfLua lsp_document_symbols<CR>', { silent = true, noremap = true, desc = 'Document Symbols' })
vim.keymap.set('n', '<leader>fSw', '<cmd>FzfLua lsp_workspace_symbols<CR>', { silent = true, noremap = true, desc = 'Workspace Symbols' })

vim.keymap.set('n', '<leader>fl', '', { silent = true, noremap = true, desc = 'LSP' })
vim.keymap.set('n', '<leader>fld', '<cmd>FzfLua lsp_definitions<CR>', { silent = true, noremap = true, desc = 'Definitions' })
vim.keymap.set('n', '<leader>flr', '<cmd>FzfLua lsp_references<CR>', { silent = true, noremap = true, desc = 'References' })
vim.keymap.set('n', '<leader>fli', '<cmd>FzfLua lsp_implementations<CR>', { silent = true, noremap = true, desc = 'Implementations' })
vim.keymap.set('n', '<leader>flt', '<cmd>FzfLua lsp_type_definitions<CR>', { silent = true, noremap = true, desc = 'Type Definitions' })

vim.keymap.set('n', '<leader>fe', '', { silent = true, noremap = true, desc = 'Extra' })
vim.keymap.set('n', '<leader>fec', '<cmd>FzfLua commands<CR>', { silent = true, noremap = true, desc = 'Commands' })
vim.keymap.set('n', '<leader>feh', '<cmd>FzfLua help_tags<CR>', { silent = true, noremap = true, desc = 'Help Tags' })
vim.keymap.set('n', '<leader>fes', '<cmd>FzfLua highlights<CR>', { silent = true, noremap = true, desc = 'Highlights' })
vim.keymap.set('n', '<leader>few', '<cmd>FzfLua spell_suggest<CR>', { silent = true, noremap = true, desc = 'Spell Suggest' })

vim.keymap.set('n', '<leader>fr', '', { silent = true, noremap = true, desc = 'Git' })
vim.keymap.set('n', '<leader>frc', '<cmd>FzfLua git_commits<CR>', { silent = true, noremap = true, desc = 'Commits' })
vim.keymap.set('n', '<leader>frb', '<cmd>FzfLua git_branches<CR>', { silent = true, noremap = true, desc = 'Branches' })
vim.keymap.set('n', '<leader>frs', '<cmd>FzfLua git_status<CR>', { silent = true, noremap = true, desc = 'Status' })
vim.keymap.set('n', '<leader>frf', '<cmd>FzfLua git_files<CR>', { silent = true, noremap = true, desc = 'Files' })

vim.keymap.set('n', '<leader>ft', '<cmd>FzfLua treesitter<CR>', { silent = true, noremap = true, desc = 'Treesitter' })


-- require("plugin-dev")
-- require("tools")
