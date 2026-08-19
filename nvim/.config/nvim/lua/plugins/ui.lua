-- MINI PLUGINS
require 'mini.icons'.setup()
MiniIcons.mock_nvim_web_devicons()
require 'mini.diff'.setup({
	view = {
		style = 'sign'
	}
})

require 'lualine'.setup({})

require 'noice'.setup({
	presets = {
		bottom_search = false,
		command_palette = true,
	}
})
-- hide default command-line
vim.opt.cmdheight = 0

