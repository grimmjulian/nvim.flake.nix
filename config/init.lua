vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("catppuccin").setup({
	flavour = "mocha", -- options: "latte", "frappe", "macchiato", "mocha"
})
vim.cmd.colorscheme("catppuccin")

require("oil").setup({
	view_options = {
		show_hidden = true
	}
})
require("gitsigns").setup({})
