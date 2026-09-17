-- FILE PICKER
do
	local builtin = require('telescope.builtin')
	vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'find files' })
	vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'find grep' })
	vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'find buffers' })
	vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'find help-tags' })
	vim.keymap.set('n', '<leader>fr', builtin.lsp_references, { desc = 'find references' })
end

-- NAVIGATION TREE
do
	require 'neo-tree'.setup({
		filesystem = {
			follow_current_file = {
				enabled = true,
				leave_dirs_open = false,
			},
			filtered_items = {
				hide_dotfiles = false
			}
		},
		window = {
			mappings = {
				["h"] = "navigate_up",
				["l"] = "open"
			}
		}
	})
	vim.keymap.set('n', '<leader>t', ':Neotree<CR>', { desc = 'open file tree' })
end

-- MINI FILES (file-tree in context-menu)
do
	require 'mini.files'.setup({
		mappings = {
			close = '<ESC>'
		}
	})
	vim.keymap.set('n', '<leader>T', MiniFiles.open, { desc = 'open mini-files' })
end
