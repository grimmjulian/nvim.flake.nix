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

-- Filter out ~/.config/nvim from rtp and packpath to prevent Home Manager bleed
local home_config = vim.fn.expand("$HOME/.config/nvim")

vim.opt.rtp = vim.tbl_filter(function(path)
  return path ~= home_config and path ~= home_config .. "/"
  ---@diagnostic disable-next-line: undefined-field
end, vim.opt.rtp:get())

vim.opt.packpath = vim.tbl_filter(function(path)
  return path ~= home_config and path ~= home_config .. "/"
  ---@diagnostic disable-next-line: undefined-field
end, vim.opt.packpath:get())
