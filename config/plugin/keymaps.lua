vim.keymap.set("n", "<leader>ee", require("oil").open, {nowait = true, remap = false})
vim.keymap.set("n", "<leader>ex", require("oil").open)
vim.keymap.set("n", "<leader>tt", require("oil").open)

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

vim.keymap.set('n', '<leader>lqf', vim.diagnostic.setqflist, { desc = "Open LSP diagnostics in quickfix" })
vim.keymap.set('n', '<leader>lll', vim.diagnostic.setloclist, { desc = "Open LSP diagnostics in loclist" })
