vim.opt.termguicolors = true

-- Indentation defaults (2 spaces, no tabs)
vim.opt.tabstop = 2        -- 1 tab character counts as 2 spaces
vim.opt.shiftwidth = 2     -- Size of an indent level (<< and >>)
vim.opt.expandtab = true   -- Convert tabs to spaces
vim.opt.smartindent = true -- Auto-indent new lines intelligently

vim.opt.number = true
vim.opt.relativenumber = true

-- search
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.incsearch = true

-- UI
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.cursorline = true

-- scrolling
vim.opt.scrolloff = 8

-- splits open in sane directions
vim.opt.splitbelow = true
vim.opt.splitright = true

-- keep undo history
vim.opt.undofile = true

-- faster update time
vim.opt.updatetime = 250

-- better completion experience
vim.opt.completeopt = "menuone,noselect"

vim.opt.list = true
vim.opt.listchars = {
  tab = "»·",
  trail = "·",
  space = "·",
  eol = "↴",
}

vim.opt.foldcolumn = "auto:9"

vim.opt.mouse = ""
