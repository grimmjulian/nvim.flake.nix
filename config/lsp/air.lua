local utils = require("utils")
local has_air_config = utils.create_config_checker({ "air.toml", ".air.toml" })

return ({
  cmd = { "air", "language-server" },
  filetypes = { "r", "rmd" },
  root_markers = { "flake.nix", ".git" },
  on_attach = function(client, bufnr)
    if has_air_config(bufnr) then
      vim.api.nvim_create_autocmd("BufWritePre", {
        buffer = bufnr,
        group = vim.api.nvim_create_augroup("AirAutoFormat_" .. bufnr, { clear = true }),
        callback = function()
          vim.lsp.buf.format({ async = false })
        end,
      })
    end
  end,
})
