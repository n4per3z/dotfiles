local installed = {
	['catppuccin'] = 'catppuccin-mocha',
	['catppuccin-latte'] = 'catppuccin-latte',
	['everforest'] = 'everforest',
	['gruvbox'] = 'gruvbox',
	['tokyo-night'] = 'tokyonight',
}

local function omarchy_colorscheme()
	local function read_file(path)
		path = vim.fn.expand(path)
		local file = io.open(path, 'r')
		if not file then
			return nil
		end

		local content = file:read('*l')
		file:close()
		return content
	end

	local colorscheme = read_file('~/.local/state/omarchy/current/theme.name')
	return installed[colorscheme]
end

local function reload()
	local colorscheme = omarchy_colorscheme() or 'tokyonight'
	vim.cmd.colorscheme(colorscheme)

	local transparent_groups = {
		'Normal',
		'NormalNC',
		'NormalFloat',
		'FloatBorder',
		'WinSeparator',
		'VertSplit',
		'SignColumn',
	}
	for _, group in ipairs(transparent_groups) do
		vim.api.nvim_set_hl(0, group, { bg = 'none' })
	end
end

reload()

return {
	reload = reload,
}
