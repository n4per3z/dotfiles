-- MASON: Manage language servers and linters
require('mason').setup()

-- TREE-SITTER: Syntax highlighting provided by AST
require('nvim-treesitter').install {
	'lua', 'vim', 'markdown', 'javascript', 'typescript', 'vue', 'kotlin'
}


-- LOAD LANGUAGE SERVERS
require 'plugins.lsp.lua-ls'
require 'plugins.lsp.markdown-ls'

-- KEYMAPS
vim.api.nvim_create_autocmd('LspAttach', {
	callback = function(event)
		vim.keymap.set('n', 'gd', vim.lsp.buf.definition, {
			buffer = event.buf,
			desc = 'Go to definition',
		})

		vim.keymap.set('n', '<leader>lf', vim.lsp.buf.format, {
			desc = 'Format current buffer'
		})
	end,
})
