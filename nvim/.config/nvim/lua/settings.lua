local opt = vim.opt

-- EDITOR
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.wrap = false
opt.conceallevel = 2

-- INDENTATION
opt.tabstop = 4
opt.smartindent = true
opt.autoindent = true
opt.expandtab = false -- force tabstops
opt.softtabstop = 0 -- force tabstops
opt.smarttab = false -- force tabstops
opt.shiftwidth = 0 -- force tabstop

-- COMPLETION
vim.opt.completeopt = "menu,menuone,noselect,popup"
vim.o.autocomplete = true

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

-- HIGHLIGHT YANKED TEXT
vim.api.nvim_create_autocmd({"TextYankPost"}, {
	callback = function()
		vim.hl.on_yank({
			higroup = "Visual",
			timeout = 300,
		})
	end,
})
