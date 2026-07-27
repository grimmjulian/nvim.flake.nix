vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("catppuccin").setup({
  flavour = "mocha", -- options: "latte", "frappe", "macchiato", "mocha"
})
vim.cmd.colorscheme("catppuccin")

require("oil").setup()
require("gitsigns").setup({})
