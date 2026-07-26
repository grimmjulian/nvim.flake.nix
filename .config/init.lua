print("clean neovim")

-- Enable filetype detection and syntax highlighting
vim.cmd("filetype plugin indent on")
vim.cmd("syntax enable")
vim.opt.termguicolors = true

-- Configure Catppuccin (options: "latte", "frappe", "macchiato", "mocha")
require("catppuccin").setup({
	flavour = "mocha",
})

-- Set the colorscheme
vim.cmd.colorscheme("catppuccin")

vim.lsp.enable('lua_ls')
vim.lsp.enable('nil')
