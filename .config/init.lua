vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Configure Catppuccin (options: "latte", "frappe", "macchiato", "mocha")
require("catppuccin").setup({
  flavour = "mocha",
})

-- Set the colorscheme
vim.cmd.colorscheme("catppuccin")

vim.lsp.enable('lua_ls')
vim.lsp.enable('nil')
vim.lsp.enable('r_language_server')
vim.lsp.enable('air')
vim.lsp.enable('jarl')

vim.keymap.set('n', '<leader>lf', function()
  vim.lsp.buf.format({ async = true })
end, { desc = "Format buffer with LSP" })
