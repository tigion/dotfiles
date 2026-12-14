vim.pack.add({
  -- This plugin adds a simple session management to Neovim.
  'https://github.com/tigion/sessions.nvim',
})

require('sessions').setup({
  auto_save = false,
})

vim.keymap.set('n', '<Leader>ws', '<Cmd>Session save<CR>', { desc = 'Save session (cwd)' })
vim.keymap.set('n', '<Leader>wl', '<Cmd>Session load<CR>', { desc = 'Load session (cwd)' })
