vim.pack.add({
  -- This plugin adds a easy Neovim-Tmux navigation to Neovim.
  'https://github.com/alexghergh/nvim-tmux-navigation',

  -- This plugin lets you navigate your code with search labels,
  -- enhanced character motions, and Treesitter integration.
  'https://github.com/folke/flash.nvim',
})

-- nvim-tmux-navigation

require('nvim-tmux-navigation').setup({
  -- disable_when_zoomed = true,
})

vim.keymap.set('n', '<C-h>', '<Cmd>NvimTmuxNavigateLeft<CR>', { desc = 'Go to the left window/pane' })
vim.keymap.set('n', '<C-j>', '<Cmd>NvimTmuxNavigateDown<CR>', { desc = 'Go to the down window/pane' })
vim.keymap.set('n', '<C-k>', '<Cmd>NvimTmuxNavigateUp<CR>', { desc = 'Go to the up window/pane' })
vim.keymap.set('n', '<C-l>', '<Cmd>NvimTmuxNavigateRight<CR>', { desc = 'Go to the right window/pane' })
-- vim.keymap.set('n', '<C-\\>', '<Cmd>NvimTmuxNavigateLastActive<CR>', { desc = 'Go to the previous window/pane' })
-- vim.keymap.set('n', '<C-Space>', '<Cmd>NvimTmuxNavigateNext<CR>', { desc = 'Go to the next window/pane' })

-- flash.nvim

-- NOTE: Replaces the default `s` and `S` substitute key mappings for
--       characterwise and linewise deletions. (`:help s`)

require('flash').setup({
  labels = 'asdfghjklqwertzuiopyxcvbnm', -- Switched `y` and `z`.
  search = {
    multi_window = true,
  },
  label = {
    distance = true,
    -- min_pattern_length = 2,
  },
  modes = {
    -- Search with `/` or `?`.
    search = {
      enabled = false, -- Disabled, toggle manually with `<C-s>`.
    },
    -- Motions with `f`, `F`, `t`, `T`, `;` and `,`.
    char = {
      enabled = true,
      jump_labels = false,
    },
    treesitter = {
      -- labels = 'asdfghjklqwertzuiopyxcvbnm',
    },
  },
})

vim.keymap.set('n', 's', function() require('flash').jump() end, { desc = 'Flash' })
vim.keymap.set('n', 'S', function() require('flash').treesitter() end, { desc = 'Flash Treesitter' })
vim.keymap.set('o', 'r', function() require('flash').remote() end, { desc = 'Remote Flash' })
vim.keymap.set({ 'o', 'x' }, 'R', function() require('flash').treesitter_search() end, { desc = 'Treesitter Search' })
vim.keymap.set('c', '<C-s>', function() require('flash').toggle() end, { desc = 'Toggle Flash Search' })
-- vim.keymap.set(
--   { 'n', 'x', 'o' },
--   '<CR>',
--   function() require('flash').treesitter({ actions = { ['<CR>'] = 'next', ['<BS>'] = 'prev' } }) end,
--   { desc = 'Treesitter incremental selection' }
-- )
