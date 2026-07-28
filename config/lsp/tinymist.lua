local utils = require("utils")

-- Optional: check if a typst project config/manifest exists for format-on-save
local has_typst_config = utils.create_config_checker({ "typstfmt.toml", "typst.toml" })

return {
  cmd = { "tinymist" },
  filetypes = { "typst" },
  root_markers = { "typstfmt.toml", "typst.toml", "flake.nix", ".git" },
  on_attach = function(client, bufnr)
    if has_typst_config(bufnr) then
      vim.api.nvim_create_autocmd("BufWritePre", {
        buffer = bufnr,
        group = vim.api.nvim_create_augroup("TypstAutoFormat_" .. bufnr, { clear = true }),
        callback = function()
          vim.lsp.buf.format({ async = false })
        end,
      })
    end
  end,
}
