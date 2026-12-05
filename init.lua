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
vim.g.termguicolors = true
vim.o.sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
vim.diagnostic.config({ virtual_text = false })

vim.keymap.set("n", "<c-h>", "<c-w>h")
vim.keymap.set("n", "<c-j>", "<c-w>j")
vim.keymap.set("n", "<c-k>", "<c-w>k")
vim.keymap.set("n", "<c-l>", "<c-w>l")
vim.keymap.set("n", ";", ":")

if vim.g.neovide then
	vim.g.guifont = "JetBrainsMono Nerd Font:h12"
end

-- Save file
vim.keymap.set("n", "<C-s>", "<cmd>w<CR>", { silent = true, noremap = true, desc = "Save File" })

-- Clear highlights
vim.keymap.set("n", "<esc>", "<cmd>noh<CR>", { silent = true, noremap = true, desc = "Clear Highlights" })

vim.keymap.set({ "n", "v" }, "<leader>d", '"+d', { desc = "Cut to clipboard" })
vim.keymap.set({ "n", "v" }, "<leader>p", '"+p', { desc = "Paste from clipboard" })
vim.keymap.set({ "n", "v" }, "<leader>x", '"+x', { desc = "Cut to clipboard" })
vim.keymap.set({ "n", "v" }, "<leader>y", '"+y', { desc = "Copy to clipboard" })

-- Paste without yanking (Visual mode)
vim.keymap.set("x", "p", "P", { silent = true, noremap = true, desc = "Paste without yanking" })

-- Buffer commands
vim.keymap.set("n", "<leader>bc", "<cmd>bdelete<cr>", { silent = true, noremap = true, desc = "Close Buffer" })
vim.keymap.set("n", "<leader>bn", "<cmd>bnext<cr>", { silent = true, noremap = true, desc = "Next Buffer" })
vim.keymap.set("n", "<leader>bp", "<cmd>bprevious<cr>", { silent = true, noremap = true, desc = "Previous Buffer" })

-- Filesystem group (header)
vim.keymap.set("n", "<leader>e", "", { silent = true, noremap = true, desc = "Filesystem" })

gh = function(x)
	return "https://github.com/" .. x
end

vim.pack.add({
	{ src = gh("rebelot/kanagawa.nvim") },
}, { confirm = false })

vim.cmd("colorscheme kanagawa")

require("core")
require("git")
require("blink")
require("editor")
require("filesystem")
require("treesitter")
require("tools")
require("formatting")
require("search")
