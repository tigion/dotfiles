local M = {}

local icons = require('tigion.core.icons')

---Returns Copilot status as formatted string.
---@return string
function M.status()
  local icon = icons.copilot.disabled

  local has_copilot = pcall(require, 'copilot')
  if not has_copilot then return icon end

  -- local copilot_is_enabled = has_copilot and not require('copilot.client').is_disabled() or false
  local status = require('copilot.status').data.status
  if status == 'Normal' then
    icon = icons.copilot.enabled
  elseif status == 'InProgress' then
    icon = icons.copilot.progress
  elseif status == 'Warning' then
    icon = icons.copilot.warning
  else
    icon = icons.copilot.not_connected
  end

  return icon
end

---Returns Copilot status color.
---@return string|nil
function M.color()
  local has_copilot = pcall(require, 'copilot')
  if not has_copilot then return nil end

  local status = require('copilot.status').data.status
  if status == 'Normal' then
    return 'Special'
  elseif status == 'InProgress' then
    return 'Special'
  elseif status == 'Warning' then
    return 'DiagnosticWarn'
  end
end

---Returns true if Copilot active otherwise false.
---@return boolean
function M.condition()
  local has_copilot = pcall(require, 'copilot')
  local copilot_is_enabled = has_copilot and not require('copilot.client').is_disabled() or false
  return copilot_is_enabled
end

return M
