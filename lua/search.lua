vim.pack.add({
	{ src = gh("ibhagwan/fzf-lua") },
}, { confirm = false })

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
