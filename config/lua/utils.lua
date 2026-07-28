local M = {}

function M.create_config_checker(config_files)
  return function(bufnr)
    bufnr = bufnr or 0
    local buf_path = vim.api.nvim_buf_get_name(bufnr)
    local root_dir = vim.fs.dirname(buf_path)

    if not root_dir or root_dir == "" then
      root_dir = vim.fn.getcwd()
    end

    local config = vim.fs.find(config_files, {
      path = root_dir,
      upward = true,
    })

    return #config > 0
  end
end

return M
