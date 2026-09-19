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
opt.completeopt = 'menu,menuone,noselect,popup'
vim.o.autocomplete = true

-- HIGHLIGHT YANKED TEXT
vim.api.nvim_create_autocmd({'TextYankPost'}, {
	callback = function()
		vim.hl.on_yank({
			higroup = 'Visual',
			timeout = 300,
		})
	end,
})

-- AUTO-SAVE
vim.opt.updatetime = 1000 -- milliseconds
vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
	pattern = "*",
	callback = function()
		if not vim.bo.modified or vim.bo.buftype ~= "" then
			return
		end
		local diagnostics = vim.diagnostic.get(0, {
			severity = vim.diagnostic.severity.ERROR,
		})
		if #diagnostics > 0 then
			return
		end

		vim.cmd("silent update")
	end,
})
