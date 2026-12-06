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
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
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

-- Filesystem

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

vim.pack.add({
	{ src = gh("nvim-lualine/lualine.nvim") },
	{ src = gh("nvim-mini/mini.notify") },
	{ src = gh("nvim-mini/mini.clue") },
	{ src = gh("nvim-mini/mini.icons") },
}, { confirm = false })

require("lualine").setup({
	sections = {
		lualine_x = { "overseer" },
	},
})

require("mini.notify").setup({})

local miniclue = require("mini.clue")
miniclue.setup({
	triggers = {
		-- Leader triggers
		{ mode = { "n", "x" }, keys = "<Leader>" },

		-- `[` and `]` keys
		{ mode = "n", keys = "[" },
		{ mode = "n", keys = "]" },

		-- Built-in completion
		{ mode = "i", keys = "<C-x>" },

		-- `g` key
		{ mode = { "n", "x" }, keys = "g" },

		-- Marks
		{ mode = { "n", "x" }, keys = "'" },
		{ mode = { "n", "x" }, keys = "`" },

		-- Registers
		{ mode = { "n", "x" }, keys = '"' },
		{ mode = { "i", "c" }, keys = "<C-r>" },

		-- Window commands
		{ mode = "n", keys = "<C-w>" },

		-- `z` key
		{ mode = { "n", "x" }, keys = "z" },
	},

	window = { delay = 0 },

	clues = {
		-- Enhance this by adding descriptions for <Leader> mapping groups
		miniclue.gen_clues.square_brackets(),
		miniclue.gen_clues.builtin_completion(),
		miniclue.gen_clues.g(),
		miniclue.gen_clues.marks(),
		miniclue.gen_clues.registers(),
		miniclue.gen_clues.windows(),
		miniclue.gen_clues.z(),
	},
})

-- LSP Setup

vim.pack.add({
	{ src = gh("mason-org/mason-lspconfig.nvim") },
	{ src = gh("mason-org/mason.nvim") },
	{ src = gh("neovim/nvim-lspconfig") },
	{ src = gh("rachartier/tiny-inline-diagnostic.nvim") },
}, { confirm = false })

require("mason").setup({})
require("mason-lspconfig").setup({
	ensure_installed = {
		-- Lua
		"lua_ls",

		-- Markdown
		"marksman",

		-- Python

		"basedpyright",
		"ruff",

		-- Web Dev
		"biome",
		"oxlint",
		"html",
		"cssls",
		"ts_ls",
		"tailwindcss",
		"astro",
		"svelte",

		-- Config
		"groovyls",
		"jsonls",
		"yamlls",

		-- Formatting
		"dprint",

		-- Java
		"jdtls",
		"gradle_ls",

		-- C/C++
		"clangd",

		-- C# disabled for now till the registry gets updated
		-- "omnisharp",

		-- Spelling
		"typos_lsp",

		-- UI
		"slint_lsp",
	},

	automatic_enable = {
		"biome",
		"oxlint",
		"dprint",
		"slint_lsp",
		"html",
		"cssls",
		"tailwindcss",
		"lua_ls",
		"basedpyright",
		"astro",
		"svelte",
		"clangd",
		"jdtls",
		"gdscript",
		"jsonls",
		"yamlls",
		"ruff",
		"gradle_ls",
		"groovyls",
	},
})

require("tiny-inline-diagnostic").setup()

vim.keymap.set("n", "<leader>lk", function()
	vim.lsp.buf.hover({ border = "rounded" })
end, { desc = "Hover" })

vim.keymap.set("n", "<leader>la", function()
	vim.lsp.buf.code_action()
end, { desc = "Code Action" })

vim.keymap.set("n", "<leader>ld", function()
	vim.lsp.buf.definition()
end, { desc = "Go to Definition" })

vim.keymap.set("n", "<leader>lr", function()
	vim.lsp.buf.rename()
end, { desc = "Rename" })

vim.keymap.set("n", "<leader>ls", function()
	vim.lsp.buf.signature_help({ border = "rounded" })
end, { desc = "Signature Help" })

vim.keymap.set("n", "<leader>li", function()
	vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = "Toggle Inlay Hints" })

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

-- Tasks

vim.pack.add({
	{ src = gh("stevearc/overseer.nvim") },
}, { confirm = false })

require("overseer").setup({
	task_list = {
		direction = "right",
	},
})

vim.keymap.set("n", "<leader>r", "", { desc = "Tasks" })
vim.keymap.set("n", "<leader>rr", function()
	require("overseer").run_task()
end, { desc = "Run Task" })

vim.keymap.set("n", "<leader>ro", function()
	require("overseer").toggle()
end, { desc = "Open Overseer" })

-- Git

vim.pack.add({
	{ src = gh("lewis6991/gitsigns.nvim") },
}, { confirm = false })

require("gitsigns").setup({
	on_attach = function(bufnr)
		local gitsigns = require("gitsigns")

		local function map(mode, l, r, opts)
			opts = opts or {}
			opts.buffer = bufnr
			opts.desc = opts.desc or "Gitsigns"
			vim.keymap.set(mode, l, r, opts)
		end

		-- Navigation
		map("n", "]c", function()
			if vim.wo.diff then
				vim.cmd.normal({ "]c", bang = true })
			else
				gitsigns.nav_hunk("next")
			end
		end, { desc = "Next hunk" })

		map("n", "[c", function()
			if vim.wo.diff then
				vim.cmd.normal({ "[c", bang = true })
			else
				gitsigns.nav_hunk("prev")
			end
		end, { desc = "Prev hunk" })

		-- Actions
		map("n", "<leader>hs", gitsigns.stage_hunk, { desc = "Stage hunk" })
		map("n", "<leader>hr", gitsigns.reset_hunk, { desc = "Reset hunk" })

		map("v", "<leader>hs", function()
			gitsigns.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
		end, { desc = "Stage hunk" })

		map("v", "<leader>hr", function()
			gitsigns.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
		end, { desc = "Reset hunk" })

		map("n", "<leader>hS", gitsigns.stage_buffer, { desc = "Stage buffer" })
		map("n", "<leader>hR", gitsigns.reset_buffer, { desc = "Reset buffer" })
		map("n", "<leader>hp", gitsigns.preview_hunk, { desc = "Preview hunk" })
		map("n", "<leader>hi", gitsigns.preview_hunk_inline, { desc = "Preview hunk inline" })

		map("n", "<leader>hb", function()
			gitsigns.blame_line({ full = true })
		end, { desc = "Blame line (full)" })

		map("n", "<leader>hd", gitsigns.diffthis, { desc = "Diff against index" })

		map("n", "<leader>hD", function()
			gitsigns.diffthis("~")
		end, { desc = "Diff against last commit" })

		map("n", "<leader>hQ", function()
			gitsigns.setqflist("all")
		end, { desc = "All hunks to quickfix" })
		map("n", "<leader>hq", gitsigns.setqflist, { desc = "Hunks to quickfix" })

		-- Toggles
		map("n", "<leader>tb", gitsigns.toggle_current_line_blame, { desc = "Toggle line blame" })
		map("n", "<leader>tw", gitsigns.toggle_word_diff, { desc = "Toggle word diff" })

		-- Text object
		map({ "o", "x" }, "ih", gitsigns.select_hunk, { desc = "Select hunk" })
	end,
})

-- Treesitter

vim.pack.add({
	{ src = gh("nvim-treesitter/nvim-treesitter") },
	{ src = gh("nvim-treesitter/nvim-treesitter-textobjects") },
	{ src = gh("nvim-treesitter/nvim-treesitter-context") },
	{ src = gh("JoosepAlviste/nvim-ts-context-commentstring") },
}, { confirm = false })

local treesitter = require("configs.treesitter")
local languages = treesitter.languages
local configs = treesitter.configs

require("nvim-treesitter").install(languages)

for _, lang in ipairs(languages) do
	local lang_config = configs and configs[lang]
	if lang_config then
		for _, value in ipairs(lang_config) do
			languages[#languages + 1] = value
		end
		vim.treesitter.language.register(lang, lang_config)
	end
end

vim.api.nvim_create_autocmd("FileType", {
	pattern = languages,
	callback = function()
		vim.treesitter.start()
		vim.opt.foldmethod = "expr"
		vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
	end,
})

require("blink")
require("editor")
require("filesystem")
require("tools")
require("formatting")
require("search")
