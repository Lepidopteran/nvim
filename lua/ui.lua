local gh = function(x)
	return "https://github.com/" .. x
end

vim.pack.add({
	"https://github.com/rebelot/kanagawa.nvim",
})

vim.cmd("colorscheme kanagawa")
-- require("lualine").setup({
-- 	sections = {
-- 		lualine_x = { "overseer" },
-- 	},
-- })
--
-- require("fidget").setup({})
