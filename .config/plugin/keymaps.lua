vim.keymap.set("n", "<leader>ee", function()
  if vim.bo.filetype == "netrw" then
    vim.cmd("b#")
  else
    vim.cmd("Ex")
  end
end)

vim.keymap.set("n", "<leader>gs", function() vim.cmd("Git") end)

vim.keymap.set('n', '<leader>lf', function()
  vim.lsp.buf.format({ async = true })
end, { desc = "Format buffer with LSP" })
