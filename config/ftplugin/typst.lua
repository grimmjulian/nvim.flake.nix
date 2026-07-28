-- Map <leader>tp to toggle preview specifically for Typst buffers
vim.keymap.set("n", "<leader>tp", "<cmd>TypstPreviewToggle<CR>", {
  buffer = true,
  desc = "Typst: Toggle Preview",
})
