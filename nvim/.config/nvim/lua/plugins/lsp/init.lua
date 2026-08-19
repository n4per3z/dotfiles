
-- LANGUAGE SERVERS & SYNTAX HIGHLIGHTING
require('mason').setup()

-- TREE-SITTER

require('nvim-treesitter').install {
	'lua', 'vim', 'markdown', 'javascript', 'typescript', 'vue', 'kotlin'
}

vim.keymap.set('n', '<leader>lf', vim.lsp.buf.format, { desc = 'format current buffer' })

-- LUA CONFIGURATION
vim.lsp.config('lua_ls', {
	cmd = { "lua-language-server" },

	filetypes = { "lua" },
	root_markers = { ".git" },
	settings = {
		Lua = {
			runtime = { version = "LuaJIT", },
			diagnostics = { globals = { "vim" }, },
			workspace = {
				library = vim.api.nvim_get_runtime_file("", true),
				checkThirdParty = false,
			},
		},
	}
})
vim.lsp.enable('lua_ls')

