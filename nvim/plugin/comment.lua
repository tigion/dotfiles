-- TODO: Replace `todo-comments.nvim` with a custom implementation?

vim.pack.add({
  -- This plugin enhances Neovim's native comments.
  'https://github.com/folke/ts-comments.nvim',

  -- This plugin highlights, lists and searches todo comments in your projects in Neovim.
  'https://github.com/folke/todo-comments.nvim',
  'https://github.com/nvim-lua/plenary.nvim', -- Dependency (deprecated?)
})

-- ts-comments.nvim

require('ts-comments').setup()

-- todo-comments.nvim

require('todo-comments').setup({
  signs = false,
})

vim.keymap.set('n', 'öt', function() Snacks.picker.todo_comments() end, { desc = 'Find in TODO comments' })
