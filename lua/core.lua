-- Theme

-- UI Setup

vim.pack.add({
	{ src = gh("nvim-lualine/lualine.nvim") },
	{ src = gh("j-hui/fidget.nvim") },
	{ src = gh("nvim-mini/mini.clue") },
	{ src = gh("nvim-mini/mini.icons") },
}, { confirm = false })

require("lualine").setup({
	sections = {
		lualine_x = { "overseer" },
	},
})

require("fidget").setup({})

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
