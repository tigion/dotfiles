if not IS_ALLOWED_PLUGIN then return end

vim.pack.add({
  -- This plugin lets you use GitHub Copilot in Neovim.
  -- Used for code completion and suggestions.
  'https://github.com/zbirenbaum/copilot.lua',
})

require('copilot').setup({
  panel = {
    enabled = false,
  },
  suggestion = {
    -- enabled = true,
    auto_trigger = true, -- Automatically show suggestions. If false, use keymap accept, next or prev to trigger suggestion.
    keymap = {
      accept = false, -- Use custom keymap in keys section instead '<Tab>'.
      accept_word = '<C-f>',
      accept_line = '<C-F>',
      next = '<C-g>', -- '<M-]>'
      prev = '<C-G>', -- '<M-[>'
      dismiss = '<C-e>',
    },
  },
  nes = {
    enabled = false,
  },
  filetypes = {
    ['markdown'] = true,
    -- ['yaml'] = true,
  },
})

vim.keymap.set('n', '<Leader>taa', function()
  local command = require('copilot.command')
  local disabled = require('copilot.client').is_disabled()

  if disabled then
    command.enable()
  else
    command.disable()
  end

  vim.notify('Copilot ' .. (disabled and 'enabled' or 'disabled'))
end, { desc = 'Toggle Copilot' })

vim.keymap.set('i', '<Tab>', function()
  local suggestion = require('copilot.suggestion')

  if suggestion.is_visible() then
    suggestion.accept()
    return ''
  end

  return '<Tab>' -- Fallback to normal tab.
end, { expr = true, desc = 'Copilot: Accept' })
