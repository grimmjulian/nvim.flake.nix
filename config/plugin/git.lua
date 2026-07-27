require("gitsigns").setup({})

vim.api.nvim_create_autocmd("FileType", {
  pattern = {"fugitive", "fugitiveblame"},
  callback = function(event)
    -- Map 'q' to close the buffer/window locally in fugitive buffers
    vim.keymap.set("n", "q", "<cmd>close<CR>", {
      buffer = event.buf,
      silent = true,
      nowait = true,
      desc = "Close Fugitive status window",
    })
  end,
})
