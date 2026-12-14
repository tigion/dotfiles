vim.pack.add({
  -- This plugin helps you to remember your Neovim keymaps in Neovim.
  'https://github.com/folke/which-key.nvim',
  'https://github.com/nvim-mini/mini.icons', -- Dependency
})

require('which-key').setup({
  preset = 'helix', ---@type false | "classic" | "modern" | "helix"
  delay = 300,
  expand = 2, -- expand groups with max 2 child keymaps
  spec = {
    { '<Esc>', hidden = true },
    -- { '<Leader>', group = '' },
    { '<Leader>c', group = 'Code' },
    { '<Leader>g', group = 'Git' },
    { '<Leader>t', group = 'Toggle' },
    { '<Leader>x', group = 'Trouble' },
    { 'ö', group = 'Find (Snacks.picker)' },
    { 'Ö', group = 'Find (Telescope)' },
  },
})

vim.keymap.set(
  'n',
  '<leader>?',
  function() require('which-key').show({ global = false }) end,
  { desc = 'Local buffer keymaps' }
)
vim.keymap.set('n', '<leader>??', function() require('which-key').show() end, { desc = 'Global keymaps' })
