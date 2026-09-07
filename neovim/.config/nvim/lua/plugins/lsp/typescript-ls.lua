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
	},
	on_init = function(client)
		local retries = 0

		local function typescript_handler(_, result, context)
			local ts_client = vim.lsp.get_clients({ bufnr = context.bufnr, name = 'ts_ls' })[1]

			if not ts_client then
				if retries <= 10 then
					retries = retries + 1
					vim.defer_fn(function()
						typescript_handler(_, result, context)
					end, 100)
				else
					vim.notify('Could not find `ts_ls` lsp client required by `vue_ls`.', vim.log.levels.ERROR)
				end
				return
			end

			local param = unpack(result)
			local id, command, payload = unpack(param)
			ts_client:exec_cmd({
				title = 'vue_request_forward',
				command = 'typescript.tsserverRequest',
				arguments = {
					command,
					payload,
				},
			}, { bufnr = context.bufnr }, function(_, r)
				local response_data = { { id, r and r.body } }
				client:notify('tsserver/response', response_data)
			end)
		end

		client.handlers['tsserver/request'] = typescript_handler
	end,
})

vim.lsp.enable({
	'ts_ls',
	'vue_ls',
})
