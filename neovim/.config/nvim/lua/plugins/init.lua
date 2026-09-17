local github = function(x) return 'https://github.com' .. x end

vim.pack.add({
	-- libraries
	{ src = github '/nvim-lua/plenary.nvim' },
	{ src = github '/MunifTanjim/nui.nvim' },

	-- ui
	{ src = github '/nvim-mini/mini.nvim' },
	{ src = github '/nvim-lualine/lualine.nvim' },
	{ src = github '/folke/noice.nvim' },
	{ src = github '/folke/which-key.nvim' },
	{ src = github '/meanderingprogrammer/render-markdown.nvim' },

	-- navigation
	{ src = github '/nvim-neo-tree/neo-tree.nvim', version = vim.version.range('3') },
	{ src = github '/nvim-telescope/telescope.nvim' },

	-- lsp
	{ src = github '/mason-org/mason.nvim' },
	{ src = github '/nvim-treesitter/nvim-treesitter', version = 'main' },

	-- colorschemes
	{ src = github '/folke/tokyonight.nvim' },
	{ src = github '/catppuccin/nvim' },
	{ src = github '/ellisonleao/gruvbox.nvim' },
	{ src = github '/neanias/everforest-nvim' },
})

require 'plugins.keymaps'
require 'plugins.ui'
require 'plugins.colorschemes'
require 'plugins.navigation'
require 'plugins.lsp'
