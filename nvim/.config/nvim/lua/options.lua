local opt = vim.o

-- LOOKS

opt.number = true
opt.signcolumn = "yes"
opt.cursorline = true
opt.scrolloff = 10
opt.list = true

opt.expandtab = false
opt.tabstop = 2
opt.softtabstop = 2
opt.shiftwidth = 2

vim.opt.list = true
vim.opt.listchars:append({ tab = "│ " })

-- BEHAVIOR

opt.cmdheight = 0

opt.timeoutlen = 1000
opt.updatetime = 2000

opt.ignorecase = true
opt.smartcase = true

opt.confirm = true

opt.completeopt = "menu,menuone,noselect,popup"
opt.autocomplete = true

opt.autoread = true
