-- LANGUAGE SERVERS & SYNTAX HIGHLIGHTING
require('mason').setup()

-- TREE-SITTER
require('nvim-treesitter').install {
	'lua', 'vim', 'markdown', 'javascript', 'typescript', 'vue', 'kotlin'
}

vim.keymap.set('n', '<leader>lf', vim.lsp.buf.format, { desc = 'format current buffer' })

require 'plugins.lsp.lua-ls'

