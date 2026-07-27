vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("TreesitterAutoStart", { clear = true }),
  callback = function(args)
    -- pcall safely starts treesitter if a parser exists for the filetype,
    -- and ignores it cleanly if no parser is installed.
    pcall(vim.treesitter.start, args.buf)
  end,
})
