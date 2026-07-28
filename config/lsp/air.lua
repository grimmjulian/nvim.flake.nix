local function has_air_config(bufnr)
  local buf_path = vim.api.nvim_buf_get_name(bufnr)
  local root_dir = vim.fs.dirname(buf_path)

  if not root_dir or root_dir == "" then
    root_dir = vim.fn.getcwd()
  end

  local config = vim.fs.find({ "air.toml", ".air.toml" }, {
    path = root_dir,
    upward = true,
  })

  return #config > 0
end

return ({
  cmd = { "air", "language-server" },
  filetypes = { "r", "rmd" },
  root_markers = { "flake.nix", ".git" },
  on_attach = function(client, bufnr)
    -- Only set up the BufWritePre autocommand if an air.toml file exists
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
