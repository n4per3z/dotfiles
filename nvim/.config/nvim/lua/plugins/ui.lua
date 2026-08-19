-- MINI PLUGINS

require('mini.icons').setup()
MiniIcons.mock_nvim_web_devicons()

require('lualine').setup {}

require('noice').setup({
	presets = {
		bottom_search = false,
		command_palette = true,
	}
})
vim.opt.cmdheight = 0

-- require 'mini.notify'.setup()
