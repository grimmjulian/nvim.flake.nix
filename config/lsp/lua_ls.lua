require("lazydev").setup()

local utils = require("utils")
local has_stylua_config = utils.create_config_checker({ "stylua.toml", ".stylua.toml" })

return {
  cmd = { 'lua-language-server' },
  filetypes = { 'lua' },
  root_markers = { ".luarc.json", ".luarc.jsonc", ".stylua.toml", "stylua.toml", "flake.nix", ".git" },
  on_attach = function(client, bufnr)
    if has_stylua_config(bufnr) then
      vim.api.nvim_create_autocmd("BufWritePre", {
        buffer = bufnr,
        group = vim.api.nvim_create_augroup("LuaAutoFormat_" .. bufnr, { clear = true }),
        callback = function()
          vim.lsp.buf.format({ async = false })
        end,
      })
    end
  end,
}
