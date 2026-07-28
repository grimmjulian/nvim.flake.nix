-- lsp/r_language_server.lua
local utils = require("utils")

local has_air = vim.fn.executable("air") == 1
local has_styler_config = utils.create_config_checker({ ".style.R", ".lintr" })

return {
  cmd = { 'R', '--slave', '-e', 'languageserver::run()' },
  filetypes = { 'r', 'rmd' },
  root_markers = { 'flake.nix', '.git', '.style.R', '.lintr' },
  on_attach = function(client, bufnr)
    -- Disable formatting in languageserver when air is installed
    if has_air then
      client.server_capabilities.documentFormattingProvider = false
      client.server_capabilities.documentRangeFormattingProvider = false
      return
    end

    -- If air is not installed, only format on save if a styler config is present
    if has_styler_config(bufnr) then
      vim.api.nvim_create_autocmd("BufWritePre", {
        buffer = bufnr,
        group = vim.api.nvim_create_augroup("RStylerAutoFormat_" .. bufnr, { clear = true }),
        callback = function()
          vim.lsp.buf.format({ async = false })
        end,
      })
    end
  end,
}
