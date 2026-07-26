vim.diagnostic.config({
  virtual_lines = false,
  virtual_text = {
    -- Places virtual text strictly at the end of the line (default behavior)
    virt_text_pos = 'eol',

    -- Optional visual tweaks:
    prefix = '■ ', -- Prefix before the diagnostic message
    spacing = 4, -- Space between the end of your code and the virtual text
  },
})
