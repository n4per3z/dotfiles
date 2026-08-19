local github = function(x) return 'https://github.com' .. x end

vim.pack.add({
	{ src = github '/nvim-mini/mini.nvim' },
	{ src = github '/nvim-lualine/lualine.nvim' },

	{ src = github '/folke/which-key.nvim' },

	{ src = github '/MunifTanjim/nui.nvim' }, -- dependency (UI component library)
	{ src = github '/folke/noice.nvim' },

	{ src = github '/nvim-lua/plenary.nvim' }, -- dependency
	{ src = github '/nvim-telescope/telescope.nvim' },
	{ src = github '/stevearc/oil.nvim' },

	{ src = github '/mason-org/mason.nvim' },
	{ src = github '/nvim-treesitter/nvim-treesitter', version = 'main' }
})

require 'plugins.keymaps'
require 'plugins.ui'
require 'plugins.navigation'
require 'plugins.lsp'
