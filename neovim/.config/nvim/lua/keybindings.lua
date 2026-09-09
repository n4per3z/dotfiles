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

-- navigation between splits
vim.keymap.set('n', '<C-h>', '<C-w>h')
vim.keymap.set('n', '<C-j>', '<C-w>j')
vim.keymap.set('n', '<C-k>', '<C-w>k')
vim.keymap.set('n', '<C-l>', '<C-w>l')

-- close buffer
vim.keymap.set('n', '<C-x>', '<C-w>q')

