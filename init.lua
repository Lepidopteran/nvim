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
vim.opt.timeoutlen = 100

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

local gh = function(x)
	return "https://github.com/" .. x
end

vim.pack.add({ { src = gh("rebelot/kanagawa.nvim") } }, { confirm = false })
vim.cmd.colorscheme("kanagawa")

vim.pack.add({
	{ src = gh("nvim-lualine/lualine.nvim") },
	{ src = gh("nvim-lua/plenary.nvim") },
	{ src = gh("nvim-mini/mini.nvim") },
	{ src = gh("MeanderingProgrammer/render-markdown.nvim") },
}, { confirm = false })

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

require("mini.notify").setup()
require("mini.pick").setup()

vim.ui.select = require("mini.pick").ui_select

require("lualine").setup({
	sections = {
		lualine_x = { "overseer", "filetype" },
	},
})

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

-- LSP Setup / Debugging

vim.pack.add({
	{ src = gh("mason-org/mason-lspconfig.nvim") },
	{ src = gh("mason-org/mason.nvim") },
	{ src = gh("neovim/nvim-lspconfig") },
	{ src = gh("rachartier/tiny-inline-diagnostic.nvim") },
	{ src = gh("mfussenegger/nvim-dap") },
	{ src = gh("LiadOz/nvim-dap-repl-highlights") },
}, { confirm = false })

local dap = require("dap")

dap.adapters.codelldb = {
	type = "executable",
	command = "codelldb",
}

dap.adapters.godot = {
	type = "server",
	host = "127.0.0.1",
	port = "6006",
}

require("mason").setup()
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
})

vim.lsp.enable("gdscript")

-- Install tools lazily

vim.schedule(function()
	local Package = require("mason-core.package")
	local registry = require("mason-registry")
	local title = "Tool Installer"

	local tools = {
		-- Formatting Tools
		"clang-format",
		"csharpier",
		"fantomas",
		"oxfmt",
		"prettier",
		"prettierd",
		"stylua",
		"xmlformatter",
		"gdscript-formatter",

		-- Linters and Analyzers
		"sqlfluff",

		-- Debugging Tools
		"netcoredbg",
		"codelldb",

		-- Other Tools
		"tree-sitter-cli",
	}

	registry.refresh(function()
		for _, tool in pairs(tools) do
			local package_name, version = Package.Parse(tool)
			local ok, pkg = pcall(registry.get_package, package_name)

			if ok then
				local package_version = pkg:get_installed_version()
				local package_latest = pkg:get_latest_version()

				if pkg:is_installed() and (version == nil or package_version == package_latest) then
					goto continue
				end
				vim.notify(("Installing %q"):format(tool), vim.log.levels.INFO, { title = title })
				pkg:install({ version = version }, function()
					vim.notify(("Successfully Installed %q"):format(tool), vim.log.levels.INFO, { title = title })
				end)
			else
				vim.notify(("%q is not in any mason registry"):format(tool), vim.log.levels.ERROR, { title = title })
			end

			::continue::
		end
	end)
end)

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

-- Formatting

vim.pack.add({
	{ src = gh("stevearc/conform.nvim") },
}, { confirm = false })

require("conform").setup({
	default_format_opts = {
		lsp_format = "fallback",
		stop_after_first = true,
		quiet = false,
		timeout_ms = 1000,
	},
	formatters_by_ft = {
		lua = { "stylua" },
		javascript = { "dprint", "oxfmt" },
		javascriptreact = { "dprint", "oxfmt" },
		typescript = { "dprint", "oxfmt" },
		typescriptreact = { "dprint", "oxfmt" },
		astro = { "dprint", "prettier" },
		json = { "dprint", "oxfmt" },
		rust = { "rustfmt" },
		svelte = { "dprint", "prettier" },
		html = { "dprint", "biome", "oxfmt" },
		css = { "dprint", "biome", "oxfmt" },
		scss = { "dprint", "prettier" },
		cpp = { "clang-format" },
		c = { "clang-format" },
		xml = { "xmlformatter" },
		cs = { "csharpier" },
		fsharp = { "fantomas" },
		python = { "ruff_fix", "ruff_format", "ruff_organize_imports", stop_after_first = false },
		sql = { "sqlfluff" },
		gdscript = { "gdscript-formatter" },
	},
	formatters = {
		dprint = {
			condition = function(_, ctx)
				return vim.fs.find({ "dprint.json" }, { path = ctx.filename, upward = true })[1] ~= nil
			end,
		},
		biome = {
			condition = function(_, ctx)
				return vim.fs.find({ "biome.json" }, { path = ctx.filename, upward = true })[1] ~= nil
			end,
		},
		sqlfluff = {
			args = { "--dialect", "ansi", "-" },
		},
	},
})

vim.api.nvim_create_autocmd("BufWritePre", {
	pattern = "*",
	callback = function(args)
		require("conform").format({
			bufnr = args.buf,
		})
	end,
})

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

-- UX / Session Management

vim.pack.add({
	{ src = gh("RRethy/vim-illuminate") },
	{ src = gh("lukas-reineke/indent-blankline.nvim") },
	{ src = gh("windwp/nvim-autopairs") },
	{ src = gh("windwp/nvim-ts-autotag") },
	{ src = gh("HiPhish/rainbow-delimiters.nvim") },
	{ src = gh("folke/todo-comments.nvim") },
	{ src = gh("rmagatti/auto-session") },
	{ src = gh("brenoprata10/nvim-highlight-colors") },
	{ src = gh("akinsho/toggleterm.nvim"), version = vim.version.range("*") },
}, { confirm = false })

require("todo-comments").setup({})
require("mini.surround").setup({})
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

require("auto-session").setup({
	suppressed_dirs = { "~/", "~/Projects", "~/Downloads", "/" },
	pre_save_cmds = {
		function()
			local tasks = require("overseer.task_list").list_tasks()
			local cmds = {}
			for _, task in ipairs(tasks) do
				local json = vim.json.encode(task:serialize())
				json = string.gsub(json, "\\/", "/")
				json = string.gsub(json, "'", "\\'")
				table.insert(
					cmds,
					string.format("lua require('overseer').new_task(vim.json.decode('%s')):start()", json)
				)
			end
			return cmds
		end,
	},
	pre_restore_cmds = {
		function()
			for _, task in ipairs(require("overseer").list_tasks({})) do
				task:dispose(true)
			end
		end,
	},
})

require("nvim-highlight-colors").setup({ enable_tailwind = true })

require("toggleterm").setup({
	open_mapping = [[<c-\>]],
	direction = "float",
	float_opts = {
		border = "rounded",
		winblend = 3,
		highlights = {
			border = "Normal",
			background = "Normal",
		},
	},
})

-- Diagnostics

vim.pack.add({
	{ src = gh("folke/Trouble.nvim") },
}, { confirm = false })

require("trouble").setup({})

vim.keymap.set("n", "<leader>t", "", { desc = "Trouble" })
vim.keymap.set("n", "<leader>tt", "<cmd>Trouble diagnostics toggle<cr>", { desc = "Diagnostics (Trouble)" })
vim.keymap.set(
	"n",
	"<leader>tT",
	"<cmd>Trouble diagnostics toggle filter.buf=0<cr>",
	{ desc = "Buffer Diagnostics (Trouble)" }
)
vim.keymap.set("n", "<leader>tc", "<cmd>Trouble todo toggle<cr>", { desc = "Todo (Trouble)" })
vim.keymap.set("n", "<leader>ts", "<cmd>Trouble symbols toggle focus=false<cr>", { desc = "Symbols (Trouble)" })
vim.keymap.set(
	"n",
	"<leader>tl",
	"<cmd>Trouble lsp toggle focus=false win.position=right<cr>",
	{ desc = "LSP Definitions / references / ... (Trouble)" }
)
vim.keymap.set("n", "<leader>tL", "<cmd>Trouble loclist toggle<cr>", { desc = "Location List (Trouble)" })
vim.keymap.set("n", "<leader>tQ", "<cmd>Trouble qflist toggle<cr>", { desc = "Quickfix List (Trouble)" })
vim.keymap.set("n", "<leader>fc", "<cmd>TodoFzfLua<CR>", { desc = "Find Todo" })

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
	{ src = gh("kdheepak/lazygit.nvim") },
}, { confirm = false })

vim.keymap.set("n", "<Leader>G", "<cmd>LazyGit<CR>", { desc = "Open LazyGit" })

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

-- Blink

vim.pack.add({
	{ src = gh("L3MON4D3/LuaSnip"), version = vim.version.range("2.*") },
	{ src = gh("saghen/blink.cmp"), version = vim.version.range("1.*") },
	{ src = gh("rafamadriz/friendly-snippets") },
}, { confirm = false })

require("blink.cmp").setup({
	keymap = {
		preset = "enter",
		["<C-k>"] = { "select_prev", "fallback" },
		["<C-j>"] = { "select_next", "fallback" },
	},
	sources = {
		default = { "lsp", "path", "snippets", "buffer" },
	},
	snippets = { preset = "luasnip" },
	completion = {
		menu = {
			draw = {
				components = {
					-- customize the drawing of kind icons
					kind_icon = {
						text = function(ctx)
							-- default kind icon
							local icon = ctx.kind_icon
							if ctx.item.source_name == "LSP" then
								local color_item =
									require("nvim-highlight-colors").format(ctx.item.documentation, { kind = ctx.kind })
								if color_item and color_item.abbr ~= "" then
									icon = color_item.abbr
								end
							end
							return icon .. ctx.icon_gap
						end,
						highlight = function(ctx)
							local highlight = "BlinkCmpKind" .. ctx.kind
							if ctx.item.source_name == "LSP" then
								local color_item =
									require("nvim-highlight-colors").format(ctx.item.documentation, { kind = ctx.kind })
								if color_item and color_item.abbr_hl_group then
									highlight = color_item.abbr_hl_group
								end
							end
							return highlight
						end,
					},
				},
			},
		},
		list = {
			selection = { preselect = false, auto_insert = false },
		},
	},
	fuzzy = { implementation = "prefer_rust_with_warning" },
	signature = { enabled = true },
})

-- Search

vim.pack.add({
	{ src = gh("ibhagwan/fzf-lua") },
}, { confirm = false })

vim.keymap.set("n", "<leader>f", "", { silent = true, noremap = true, desc = "Search" })
vim.keymap.set("n", "<leader>ff", "<cmd>FzfLua files<CR>", { silent = true, noremap = true, desc = "Find Files" })
vim.keymap.set("n", "<leader>fg", "<cmd>FzfLua live_grep<CR>", { silent = true, noremap = true, desc = "Live Grep" })
vim.keymap.set("n", "<leader>fb", "<cmd>FzfLua buffers<CR>", { silent = true, noremap = true, desc = "Buffers" })
vim.keymap.set("n", "<leader>fo", "<cmd>FzfLua oldfiles<CR>", { silent = true, noremap = true, desc = "Old Files" })
vim.keymap.set("n", "<leader>fm", "<cmd>FzfLua marks<CR>", { silent = true, noremap = true, desc = "Marks" })
vim.keymap.set("n", "<leader>fz", "<cmd>FzfLua zoxide<CR>", { silent = true, noremap = true, desc = "Zoxide" })

vim.keymap.set("n", "<leader>fS", "", { silent = true, noremap = true, desc = "Symbols" })
vim.keymap.set(
	"n",
	"<leader>fSd",
	"<cmd>FzfLua lsp_document_symbols<CR>",
	{ silent = true, noremap = true, desc = "Document Symbols" }
)
vim.keymap.set(
	"n",
	"<leader>fSw",
	"<cmd>FzfLua lsp_workspace_symbols<CR>",
	{ silent = true, noremap = true, desc = "Workspace Symbols" }
)

vim.keymap.set("n", "<leader>fl", "", { silent = true, noremap = true, desc = "LSP" })
vim.keymap.set(
	"n",
	"<leader>fld",
	"<cmd>FzfLua lsp_definitions<CR>",
	{ silent = true, noremap = true, desc = "Definitions" }
)
vim.keymap.set(
	"n",
	"<leader>flr",
	"<cmd>FzfLua lsp_references<CR>",
	{ silent = true, noremap = true, desc = "References" }
)
vim.keymap.set(
	"n",
	"<leader>fli",
	"<cmd>FzfLua lsp_implementations<CR>",
	{ silent = true, noremap = true, desc = "Implementations" }
)
vim.keymap.set(
	"n",
	"<leader>flt",
	"<cmd>FzfLua lsp_type_definitions<CR>",
	{ silent = true, noremap = true, desc = "Type Definitions" }
)

vim.keymap.set("n", "<leader>fe", "", { silent = true, noremap = true, desc = "Extra" })
vim.keymap.set("n", "<leader>fec", "<cmd>FzfLua commands<CR>", { silent = true, noremap = true, desc = "Commands" })
vim.keymap.set("n", "<leader>feh", "<cmd>FzfLua help_tags<CR>", { silent = true, noremap = true, desc = "Help Tags" })
vim.keymap.set("n", "<leader>fes", "<cmd>FzfLua highlights<CR>", { silent = true, noremap = true, desc = "Highlights" })
vim.keymap.set(
	"n",
	"<leader>few",
	"<cmd>FzfLua spell_suggest<CR>",
	{ silent = true, noremap = true, desc = "Spell Suggest" }
)

vim.keymap.set("n", "<leader>fr", "", { silent = true, noremap = true, desc = "Git" })
vim.keymap.set("n", "<leader>frc", "<cmd>FzfLua git_commits<CR>", { silent = true, noremap = true, desc = "Commits" })
vim.keymap.set("n", "<leader>frb", "<cmd>FzfLua git_branches<CR>", { silent = true, noremap = true, desc = "Branches" })
vim.keymap.set("n", "<leader>frs", "<cmd>FzfLua git_status<CR>", { silent = true, noremap = true, desc = "Status" })
vim.keymap.set("n", "<leader>frf", "<cmd>FzfLua git_files<CR>", { silent = true, noremap = true, desc = "Files" })

vim.keymap.set("n", "<leader>ft", "<cmd>FzfLua treesitter<CR>", { silent = true, noremap = true, desc = "Treesitter" })

-- Lua
vim.api.nvim_create_autocmd("FileType", {
	pattern = "lua",
	once = true,
	callback = function()
		require("blink.cmp").setup({
			sources = {
				per_filetype = {
					lua = { "lazydev", "lsp", "path", "snippets", "buffer" },
				},
				providers = {
					lazydev = {
						name = "LazyDev",
						module = "lazydev.integrations.blink",
						score_offset = 100,
					},
				},
			},
		})
	end,
})

-- Rust

vim.pack.add({ gh("mrcjkb/rustaceanvim") }, { confirm = false })

-- Testing

vim.pack.add({
	{ src = gh("nvim-neotest/neotest") },
	{ src = gh("nvim-neotest/nvim-nio") },
	{ src = gh("nvim-lua/plenary.nvim") },
	{ src = gh("antoinemadec/FixCursorHold.nvim") },
	{ src = gh("marilari88/neotest-vitest") },
}, { confirm = false })

require("neotest").setup({
	consumers = {
		overseer = require("neotest.consumers.overseer"),
	},
	adapters = {
		require("rustaceanvim.neotest"),
		require("neotest-vitest"),
	},
})

vim.keymap.set("n", "<leader>Ts", function()
	require("neotest").summary.toggle()
end, { desc = "Neotest Summary" })
vim.keymap.set("n", "<leader>Tw", function()
	require("neotest").watch.toggle()
end, { desc = "Neotest Run" })
vim.keymap.set("n", "<leader>Tt", function()
	require("neotest").run.run()
end, { desc = "Run Nearest" })
vim.keymap.set("n", "<leader>Tf", function()
	require("neotest").run.run(vim.fn.expand("%"))
end, { desc = "Run File" })

-- Code Generation

vim.pack.add({
	{ src = gh("danymat/neogen") },
}, { confirm = false })

require("neogen").setup({
	snippet_engine = "luasnip",
})

vim.keymap.set("n", "<leader>lD", "<cmd>Neogen<cr>", { desc = "Add Docstring" })

-- LLMs

local llama_server_url = vim.env.LLAMA_SERVER or "http://127.0.0.1:9931"
local llama_server_found = false

vim.net.request(llama_server_url .. "/v1/health", {}, function(err)
	vim.notify("Connecting to " .. llama_server_url, vim.log.levels.DEBUG)
	if err then
		vim.notify("Couldn't connect to llama server" .. err, vim.log.levels.DEBUG)
		return
	end

	llama_server_found = true
end)

vim.schedule(function()
	if llama_server_found then
		vim.pack.add({
			{ src = gh("olimorris/codecompanion.nvim"), version = vim.version.range("^20.0.0") },
		}, { confirm = false })

		require("codecompanion").setup({
			log_level = "DEBUG",
			adapters = {
				http = {
					["llama.cpp"] = function()
						return require("codecompanion.adapters").extend("openai_compatible", {
							env = {
								url = llama_server_url,
								api_key = "TERM",
								chat_url = "/v1/chat/completions",
							},
							handlers = {
								form_messages = function(self, messages)
									local system_content = {}
									local other_messages = {}
									for _, msg in ipairs(messages) do
										if msg.role == "system" then
											table.insert(system_content, msg.content)
										else
											table.insert(other_messages, msg)
										end
									end
									local final_messages = {}
									if #system_content > 0 then
										table.insert(final_messages, {
											role = "system",
											content = table.concat(system_content, "\n\n"),
										})
									end
									for _, msg in ipairs(other_messages) do
										table.insert(final_messages, msg)
									end
									local openai = require("codecompanion.adapters.http.openai_compatible")
									return openai.handlers.form_messages(self, final_messages)
								end,
								parse_message_meta = function(self, data)
									local extra = data.extra
									if extra and extra.reasoning_content then
										data.output.reasoning = { content = extra.reasoning_content }
										if data.output.content == "" then
											data.output.content = nil
										end
									end
									return data
								end,
							},
						})
					end,
				},
			},
			display = {
				chat = {
					window = {
						position = "right",
					},
				},
			},
			interactions = {
				chat = {
					adapter = "llama.cpp",
				},
				inline = {
					adapter = "llama.cpp",
				},
			},
		})

		vim.keymap.set("n", "<leader>a", "", { desc = "LLM" })
		vim.keymap.set("n", "<leader>ap", "<cmd>CodeCompanionActions<CR>", { desc = "Actions" })
		vim.keymap.set("n", "<leader>aa", "<cmd>CodeCompanionChat Toggle<CR>", { desc = "Toggle Code Companion Chat" })
		vim.keymap.set("v", "<leader>aa", "<cmd>CodeCompanionChat Add<CR>", { desc = "Add Code to Chat" })
		vim.keymap.set({ "n", "v" }, "<leader>ai", "<cmd>CodeCompanion<CR>", { desc = "Code Companion Inline" })
	end
end)

local minuet_server = vim.env.MINUET_SERVER or llama_server_url
local minuet_model = vim.env.MINUET_MODEL or "PLACEHOLDER"
local minuet_server_found = false

vim.net.request(minuet_server .. "/v1/health", {}, function(err)
	vim.notify("Connecting to " .. llama_server_url, vim.log.levels.DEBUG)
	if err then
		vim.notify("Couldn't connect to llama server" .. err, vim.log.levels.DEBUG)
		return
	end

	minuet_server_found = true
end)

vim.schedule(function()
	if minuet_server_found then
		vim.pack.add({
			{ src = gh("milanglacier/minuet-ai.nvim") },
		}, { confirm = false })

		require("minuet").setup({
			provider = "openai_fim_compatible",
			n_completions = 1,
			context_window = 4096,
			provider_options = {
				openai_fim_compatible = {
					api_key = "TERM",
					name = "Llama.cpp",
					end_point = minuet_server .. "/v1/completions",
					model = minuet_model,
					optional = {
						max_tokens = 56,
						top_p = 0.9,
					},
					template = {
						prompt = function(context_before_cursor, context_after_cursor, _)
							return "<|fim_prefix|>"
								.. context_before_cursor
								.. "<|fim_suffix|>"
								.. context_after_cursor
								.. "<|fim_middle|>"
						end,
						suffix = false,
					},
				},
			},
		})

		require("blink-cmp").setup({
			keymap = {
				["<A-y>"] = require("minuet").make_blink_map(),
			},
			sources = {
				providers = {
					minuet = {
						name = "minuet",
						module = "minuet.blink",
						async = true,
						timeout_ms = 3000,
						score_offset = 50,
					},
				},
			},
		})
	end
end)
