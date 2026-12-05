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
