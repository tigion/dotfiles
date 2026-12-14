local M = {}

---Returns the first plugin directory from a set of paths in which
---the local dev version of the plugin is located.
---@param plugin_name string
---@return string
function M.get_local_dev_path(plugin_name)
  local search_paths = {
    '~/projects/neovim', -- default path, if not found in other paths
    '~/projects/neovim/fork',
    '~/projects/private/neovim',
    '~/projects/private/neovim/fork',
  }

  for _, path in ipairs(search_paths) do
    local plugin_dir = vim.fn.expand(path) .. '/' .. plugin_name
    if vim.fn.isdirectory(plugin_dir) == 1 then return plugin_dir end
  end

  return ''
end

return M
