local has_air = vim.fn.executable("air") == 1

return {
  cmd = { 'R', '--slave', '-e', 'languageserver::run()' },
  filetypes = { 'r', 'rmd' },
  root_markers = { 'flake.nix', '.git' },
  on_attach = function(client, bufnr)
    -- Disable formatting in languageserver when air is installed
    if has_air then
      client.server_capabilities.documentFormattingProvider = false
      client.server_capabilities.documentRangeFormattingProvider = false
    end
  end,
}
