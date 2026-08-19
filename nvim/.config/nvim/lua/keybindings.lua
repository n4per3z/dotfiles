-- KEY BINDINGS
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- yank to system clipboard using Alt/Meta modifier
vim.keymap.set({'n', 'v'}, '<M-y>', '"+y', { desc = 'Yank to system clipboard' })
vim.keymap.set('n', '<M-y>', '"+Y', { desc = 'Yank line to system clipboard' })
-- paste from system clipboard using Alt/Meta modifier
vim.keymap.set({'n', 'v'}, '<M-p>', '"+p', { desc = 'Paste from system clipboard' })
vim.keymap.set({'n', 'v'}, '<M-p>', '"+P', { desc = 'Paste before from system clipboard' })

-- clear search highlight
vim.keymap.set('n', '<leader>/', function()
  vim.cmd('nohlsearch')
  vim.fn.setreg('/', '')
  vim.cmd.redrawstatus()
end, { desc = 'Clear search highlight + pattern' })
