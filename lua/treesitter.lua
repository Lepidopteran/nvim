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
