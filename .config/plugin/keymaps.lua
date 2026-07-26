vim.keymap.set("n", "<leader>ee", function()
  if vim.bo.filetype == "netrw" then
    vim.cmd("b#")
  else
    vim.cmd("Ex")
  end
end)

vim.keymap.set("n", "<leader>gs", function() vim.cmd("Git") end)
vim.keymap.set("n", "<leader>gb", function() vim.cmd.Gitsigns("blame_line") end)
-- Preview single hunk inline
vim.keymap.set('n', '<leader>gp', function() vim.cmd.Gitsigns("preview_hunk_inline") end,
  { desc = "Preview hunk inline" })

-- Toggle inline deleted lines across the whole buffer
vim.keymap.set('n', '<leader>gd', function() vim.cmd.Gitsigns("toggle_deleted") end, { desc = "Toggle deleted lines inline" })

vim.keymap.set('n', '<leader>lf', function()
  vim.lsp.buf.format({ async = true })
end, { desc = "Format buffer with LSP" })

vim.keymap.set('n', '<leader>lqf', vim.diagnostic.setqflist, { desc = "Format buffer with LSP in quickfix" })
vim.keymap.set('n', '<leader>lll', vim.diagnostic.setloclist, { desc = "Format buffer with LSP in loclist" })
