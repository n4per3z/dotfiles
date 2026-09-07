local vue_plugin_path =
	vim.fn.stdpath('data')
	.. '/mason/packages/vue-language-server/node_modules/@vue/typescript-plugin'

local vue_plugin = {
	name = '@vue/typescript-plugin',
	location = vue_plugin_path,
	languages = { 'vue' },
	configNamespace = 'typescript',
}
vim.lsp.config('ts_ls', {
	cmd = { 'typescript-language-server', '--stdio'},
	init_options = {
		plugins = { vue_plugin }
	},
	filetypes = {
		'javascript',
		'javascriptreact',
		'typescript',
		'typescriptreact',
		'vue',
	},
	root_markers = {
		'tsconfig.json',
		'jsconfig.json',
		'package.json',
		'.git',
	}
})
vim.lsp.config('vue_ls', {
	cmd = { 'vue-language-server', '--stdio' },
	filetypes = {
		'vue',
	},
	root_markers = {
		'package.json',
		'.git',
	}
})

vim.lsp.enable({
	'ts_ls',
	'vue_ls',
})
