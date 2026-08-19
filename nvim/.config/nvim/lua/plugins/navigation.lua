
-- FILE PICKER
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'find grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'find buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'find help-tags' })

-- OIL
require('oil').setup() -- buffer-like file tree

-- MINI FILES
require('mini.files').setup()
vim.keymap.set('n', '<leader>t', MiniFiles.open, { desc = 'open mini-files' })

