local M = {}

--- NOTE: Use this function only once on startup or cache the result!

---Returns true if we are in a Git repository otherwise false.
---@return boolean
function M.is_git_repo()
  -- local cwd = vim.uv.cwd()
  -- local cmd = 'cd "' .. cwd .. '"; git rev-parse --show-toplevel 2> /dev/null'

  local cmd = 'git rev-parse --show-toplevel 2> /dev/null'
  local handle = io.popen(cmd)
  if handle == nil then return false end
  local result = handle:read('*a')
  handle:close()

  return result ~= ''
end

---Returns true if we are in a proxy environment otherwise false.
---@return boolean
function M.has_proxy()
  -- Variant 1: `vim.loop.os_getenv()`
  local http_proxy = vim.loop.os_getenv('http_proxy')

  -- Variant 2: `vim.fn.system()`
  -- local http_proxy = vim.trim(vim.fn.system('echo $http_proxy'))

  -- Variant 3: `io.popen()`
  -- local cmd = 'echo $http_proxy'
  -- local handle = io.popen(cmd)
  -- if handle == nil then return false end
  -- local http_proxy = vim.trim(handle:read('*a'))
  -- handle:close()

  return http_proxy ~= nil
end

---Returns true if the current host is allowed otherwise false.
---@return boolean
function M.is_allowed_host()
  local os = vim.loop.os_uname().sysname or ''
  if os:match('Darwin') then return true end -- macOS is always allowed

  local hostname = vim.loop.os_gethostname() or ''
  local not_allowed_hostnames = {
    { name = 'ilux.*', is_pattern = true },
    { name = 'isys.*', is_pattern = true },
  }

  for _, nah in ipairs(not_allowed_hostnames) do
    if nah.is_pattern then
      if hostname:match(nah.name) then return false end
    elseif hostname == nah.name then
      return false
    end
  end

  return true
end

return M
