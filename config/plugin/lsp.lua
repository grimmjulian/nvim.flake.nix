vim.lsp.enable('lua_ls')
vim.lsp.enable('nil')
vim.lsp.enable('r_language_server')
vim.lsp.enable('air')
vim.lsp.enable('jarl')
vim.lsp.enable('tinymist')

vim.api.nvim_create_autocmd({ "BufReadPost", "BufNewFile" }, {
  group = vim.api.nvim_create_augroup("BufferStatusNotify", { clear = true }),
  callback = function(args)
    -- Ignore special/non-file buffers like terminal, NvimTree, Telescope
    if vim.bo[args.buf].buftype ~= "" then return end

    -- Small delay to give LSPs a split second to attach upon opening
    vim.defer_fn(function()
      if not vim.api.nvim_buf_is_valid(args.buf) then return end

      -- 1. Get attached LSPs
      local clients = vim.lsp.get_clients({ bufnr = args.buf })
      local lsp_names = {}
      for _, client in ipairs(clients) do
        table.insert(lsp_names, client.name)
      end
      local lsp_str = #lsp_names > 0 and table.concat(lsp_names, ", ") or "None"

      -- 2. Check Treesitter status
      local has_ts, parser = pcall(vim.treesitter.get_parser, args.buf)
      local ts_str = (has_ts and parser) and ("󰔎 " .. parser:lang()) or "None"

      -- 3. Print combined status notification
      vim.notify(
        string.format("󰒋 LSPs: %s | %s Treesitter", lsp_str, ts_str),
        vim.log.levels.INFO
      )
    end, 100) -- 100ms delay
  end,
})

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
