local M = {}

local icons = require('tigion.core.icons')

---Returns the Neovim version as formatted string.
---@return string
function M.nvim_version()
  local version = vim.version()
  local v = 'v' .. version.major .. '.' .. version.minor .. '.' .. version.patch
  -- if version.prerelease ~= nil then v = v .. '-' .. version.prerelease end
  return v
end

---Shortens a directory path to fit within a maximum length.
---@param dir_path string The original directory path.
---@param max_len number The maximum length of the shortened path. -1 for no limit.
---@param new_sep string The new separator used between directory names.
---@return string The shortened directory path.
local function shorten_dir_path(dir_path, max_len, new_sep)
  new_sep = new_sep or '/'
  max_len = math.max(max_len, -1) or -1

  local sep_len = vim.str_utfindex(new_sep, 'utf-32')

  local dirs = {}
  local len = 0
  for dir in dir_path:gmatch('[^/]+') do
    dirs[#dirs + 1] = dir
    len = len + #dir
  end
  len = len + (#dirs - 1) * sep_len

  if max_len > -1 then
    if len > max_len then
      for i = 1, #dirs do
        local dir_len = #dirs[i]
        if dir_len > 1 then
          dirs[i] = string.sub(dirs[i], 1, 1)
          len = len - (dir_len - #dirs[i])
        end
        if len <= max_len then break end
      end
    end
    if len > max_len then return '' end
  end

  return table.concat(dirs, new_sep)
end

---Returns the file path as formatted string.
---- relative to home or cwd
---- shorten if too long
---@return string
function M.dir_path()
  local file_path = vim.fn.expand('%:~:.') -- relative to home or cwd
  if file_path == '' then return '' end
  local dir_path = vim.fn.fnamemodify(file_path, ':h')
  if dir_path == '.' then return '' end

  -- local separator = '/'
  -- local suffix = '/'
  -- local separator = icons.folder.separator
  -- local suffix = icons.folder.separator
  local separator = ' ' .. icons.folder.separator .. ' '
  local suffix = ' ' .. icons.folder.separator

  local suffix_len = vim.str_utfindex(suffix, 'utf-32')
  local file_name = vim.fn.fnamemodify(file_path, ':t')

  local reserved_space = 75
  local statusbar_len = (vim.o.laststatus == 3) and vim.o.columns or vim.api.nvim_win_get_width(0)
  local max_dir_len = math.max(statusbar_len - reserved_space - suffix_len - (3 + #file_name), 0)

  local new_dir_path = shorten_dir_path(dir_path, max_dir_len, separator)
  if new_dir_path ~= '' then new_dir_path = new_dir_path .. suffix end

  return new_dir_path
end

---Returns the lsp server status as formatted string.
---@return string
function M.lsp()
  local clients = vim.lsp.get_clients({ bufnr = 0 }) -- 0 = current buffer
  local count = #clients
  if count < 1 then return '' end
  return icons.lsp.server_active .. ' ' .. count
end

---Returns the LSP servers attached to the current buffer as formatted string.
---@return string?
function M.lsp_servers()
  -- bashls, clangd, cssls, jdtls, marksman, phpactor, pyright, vimls,
  -- yamlls, ts_ls, html, typos_lsp, jsonls, ruff_lsp, lua_ls, volar
  local clients = vim.lsp.get_clients({ bufnr = 0 }) -- 0 = current buffer

  local names = {}
  for _, client in pairs(clients) do
    table.insert(names, client.name)
  end
  return table.concat(names, ',')
end

---Returns the spell checking status as formatted string.
---@return string
function M.spell()
  if not vim.wo.spell then return '' end
  return icons.option.spell
end

---Returns spell languages as formatted string if spell checking is enabled.
---@return string
function M.spell_languages()
  if not vim.wo.spell then return '' end
  -- local languages = vim.o.spelllang
  local languages = table.concat(vim.opt.spelllang:get(), ',')
  return languages
end

return M
