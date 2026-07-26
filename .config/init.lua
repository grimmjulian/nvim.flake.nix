print("clean neovim")

-- Enable filetype detection and syntax highlighting
vim.cmd("filetype plugin indent on")
vim.cmd("syntax enable")

-- Enable true color support
vim.opt.termguicolors = true

-- Configure Catppuccin (options: "latte", "frappe", "macchiato", "mocha")
require("catppuccin").setup({
	flavour = "mocha",
})

-- Set the colorscheme
vim.cmd.colorscheme("catppuccin")

-- 1. Configure the Lua Language Server natively

require("lazydev").setup()
vim.lsp.config('lua_ls', {
	cmd = { 'lua-language-server' },
	filetypes = { 'lua' },
	root_markers = { '.git', 'flake.nix' },
})

-- 2. Enable it
vim.lsp.enable('lua_ls')

vim.lsp.config('nil', {
  cmd = { 'nil' },
  filetypes = { 'nix' },
  root_markers = { 'flake.nix', '.git' },
  settings = {
    ['nil'] = {
      formatting = {
        command = { 'nixfmt' },
      },
    },
  },
})
vim.lsp.enable('nil')
