vim.lsp.config('marksman', {
	cmd = { 'marksman', 'server' },
	filetypes = { 'markdown', 'markdown.mdx' },
	root_markers = {
		'.marksman.toml',
		'.git'
	},
})

vim.lsp.enable('marksman')

-- enable 'gf' for markdown-links
vim.api.nvim_create_autocmd('FileType', {
	pattern = 'markdown',
	callback = function(event)
		vim.keymap.set('n', 'gf', vim.lsp.buf.definition, {
			buffer = event.buf,
			desc = 'Follow markdown link'
		})
	end,
})
