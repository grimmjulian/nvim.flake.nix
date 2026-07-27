vim.lsp.enable('lua_ls')
vim.lsp.enable('nil')
vim.lsp.enable('r_language_server')
vim.lsp.enable('air')
vim.lsp.enable('jarl')

vim.diagnostic.config({
  virtual_lines = false,
  virtual_text = {
    -- Places virtual text strictly at the end of the line (default behavior)
    virt_text_pos = 'eol',

    -- Optional visual tweaks:
    prefix = '■ ', -- Prefix before the diagnostic message
    spacing = 4, -- Space between the end of your code and the virtual text
    source = "if_many",
  },
  loclist = {
    format = function(diagnostic)
      local source = diagnostic.source or "LSP"
      return string.format("[%s] %s", source, diagnostic.message)
    end,
  },
  quickfix = {
    format = function(diagnostic)
      local source = diagnostic.source or "LSP"
      return string.format("[%s] %s", source, diagnostic.message)
    end,
  },
})
