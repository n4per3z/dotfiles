-- MASON: Manage language servers and linters
require 'mason'.setup()

-- TREE-SITTER: Syntax highlighting provided by AST
require 'nvim-treesitter'.install {
	'lua', 'vim', 'markdown', 'javascript', 'typescript', 'vue', 'kotlin'
}

-- LOAD LANGUAGE SERVERS
require 'plugins.lsp.lua-ls'
require 'plugins.lsp.markdown-ls'
require 'plugins.lsp.typescript-ls'

-- ENABLE LSP-COMPLETION
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("lsp_completion", { clear = true }),
  callback = function(args)
    local client_id = args.data.client_id
    if not client_id then
      return
    end

    local client = vim.lsp.get_client_by_id(client_id)
    if client and client:supports_method("textDocument/completion") then
      -- Enable native LSP completion for this client + buffer
      vim.lsp.completion.enable(true, client_id, args.buf, { autotrigger = true, })
    end
  end,
})

-- KEYMAPS
vim.api.nvim_create_autocmd('LspAttach', {
	callback = function(event)
		vim.keymap.set('n', 'gd', vim.lsp.buf.definition, {
			buffer = event.buf,
			desc = 'Go to definition',
		})

		vim.keymap.set('n', '<leader>lf', vim.lsp.buf.format, {
			desc = 'Format current buffer'
		})
	end,
})
