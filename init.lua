vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.opt.number = true
vim.opt.undofile = true
vim.opt.undodir = vim.fn.stdpath("data") .. "/undo"
vim.opt.undolevels = 1000
vim.opt.undoreload = 10000
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 0
vim.opt.expandtab = false
vim.opt.smartindent = true

vim.keymap.set("n", "<c-h>", "<c-w>h")
vim.keymap.set("n", "<c-j>", "<c-w>j")
vim.keymap.set("n", "<c-k>", "<c-w>k")
vim.keymap.set("n", "<c-l>", "<c-w>l")
vim.keymap.set("n", ";", ":")

if vim.g.neovide then
	vim.g.guifont = "JetBrainsMono Nerd Font:h12"
end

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

require("core")
require("blink")
require("search")
require("treesitter")

