-- FILE PICKER
do
	local builtin = require('telescope.builtin')
	vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'find files' })
	vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'find grep' })
	vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'find buffers' })
	vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'find help-tags' })
	vim.keymap.set('n', '<leader>fr', builtin.lsp_references, { desc = 'find references' })

end

-- OIL (buffer-like file-tree manipulation)
require 'oil'.setup()

-- MINI FILES (file-tree in context-menu)
do
	require 'mini.files'.setup({
		mappings = {
			close = '<ESC>'
		}
	})
	vim.keymap.set('n', '<leader>t', MiniFiles.open, { desc = 'open mini-files' })
end
