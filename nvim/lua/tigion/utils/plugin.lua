local M = {}

---@class PluginStats
---@field count integer
---@field active integer
---@field inactive integer
---@field updates integer

---@type PluginStats
local cached_plugin_stats = {
  count = 0,
  active = 0,
  inactive = 0,
  updates = 0,
}

---Returns the cached plugin stats.
---@return PluginStats
function M.stats()
  return {
    count = cached_plugin_stats.count,
    active = cached_plugin_stats.active,
    inactive = cached_plugin_stats.inactive,
    updates = cached_plugin_stats.updates,
  }
end

---Refreshes the cached plugin stats.
---@param fetch? boolean Fetch remote state (slow). Default: false
function M.refresh_stats(fetch)
  local plugins = vim.pack.get(nil, { info = true, offline = not fetch })
  local count = #plugins

  local active = 0
  local updates = 0
  for _, plugin in ipairs(plugins) do
    if plugin.active then active = active + 1 end
    if plugin.rev_to and plugin.rev ~= plugin.rev_to then updates = updates + 1 end
  end

  cached_plugin_stats.count = count
  cached_plugin_stats.active = active
  cached_plugin_stats.inactive = count - active
  cached_plugin_stats.updates = updates
end

---Returns true if at least one plugin has a pending update.
---@return boolean
function M.has_updates() return cached_plugin_stats.updates > 0 end

---Returns a status string like ` 3`, or an empty string without updates.
---@return string
function M.updates()
  local updates = cached_plugin_stats.updates
  return updates > 0 and ' ' .. updates or ''
end

---Fetches plugin updates in the background and refreshes the cached stats.
---Uses `vim.system` to run in the background, so it doesn't block the main Neovim process.
function M.fetch_updates()
  vim.system(
    { 'nvim', '--clean', '--headless', '+lua vim.pack.get(nil, { offline = false })', '+qa!' },
    { text = true },
    function(out)
      vim.schedule(function()
        if out.code == 0 then M.refresh_stats() end
      end)
    end
  )
end

-- Refresh plugin stats on PackChanged event, but debounce it to avoid too many refreshes.
local group = vim.api.nvim_create_augroup('UtilPluginStats', { clear = true })
local timer = assert(vim.uv.new_timer())
vim.api.nvim_create_autocmd('PackChanged', {
  group = group,
  callback = function()
    timer:stop()
    timer:start(200, 0, vim.schedule_wrap(function() M.refresh_stats() end))
  end,
})

return M
