local servers = {
	-- Svelte
	svelte = {

		-- Typescript fix
	},

	-- Spelling
	typos_lsp = {},

	-- C#
	fsautocomplete = {},
	omnisharp = {
		handlers = {
			["textDocument/definition"] = function(...)
				return require("omnisharp_extended").handler(...)
			end,
		},
		keys = {
			{
				"gd",
				function()
					require("omnisharp_extended").lsp_definitions()
				end,
				desc = "Goto Definition",
			},
		},
		enable_roslyn_analyzers = true,
		organize_imports_on_format = true,
		enable_import_completion = true,
	},
}

for server, config in pairs(servers) do
	vim.lsp.config(server, config)
	vim.lsp.enable(server)
end

-- Setup lsp diagnostics signs
local signs = {
	Error = " ",
	Warn = " ",
	Hint = " ",
	Info = " ",
}

for type, icon in pairs(signs) do
	local hl = "DiagnosticSign" .. type
	vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = hl })
end
