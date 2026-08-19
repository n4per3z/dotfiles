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
opt.completeopt = "menu,menuone,noselect,popup"
vim.o.autocomplete = true

-- HIGHLIGHT YANKED TEXT
vim.api.nvim_create_autocmd({"TextYankPost"}, {
	callback = function()
		vim.hl.on_yank({
			higroup = "Visual",
			timeout = 300,
		})
	end,
})
