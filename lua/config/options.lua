local o = vim.o

-- Line numbers
o.number = true
o.relativenumber = true
o.signcolumn = "yes"
o.cursorline = true
o.scrolloff = 8
o.wrap = false

-- Indentation
o.expandtab = true
o.shiftwidth = 2
o.tabstop = 2
o.softtabstop = 2
o.smartindent = true

-- Search
o.ignorecase = true
o.smartcase = true
o.inccommand = "split"

-- Splits
o.splitright = true
o.splitbelow = true

-- Files
o.undofile = true
o.swapfile = false
o.updatetime = 250
o.timeoutlen = 400

-- UI
o.termguicolors = true
o.pumheight = 10
o.pumborder = "rounded"
o.list = true
o.confirm = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Share the system clipboard. Deferred because on Linux this can cost ~50ms at startup.
vim.schedule(function()
  o.clipboard = "unnamedplus"
end)
