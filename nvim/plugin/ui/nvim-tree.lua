vim.pack.add({
  -- This plugin adds a file explorer tree to Neovim.
  'https://github.com/nvim-tree/nvim-tree.lua',
  'https://github.com/nvim-mini/mini.icons', -- Dependency
})

-- disable netrw at the very start of your init.lua
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
local icons = require('tigion.core.icons')

require('nvim-tree').setup({
  -- disable_netrw = true,
  filters = {
    dotfiles = false,
    custom = { '^\\.git$' }, -- ignore `.git` folder
  },
  git = {
    ignore = false, -- toggle with `I`
  },
  renderer = {
    icons = {
      glyphs = {
        folder = {
          arrow_closed = icons.folding.closed,
          arrow_open = icons.folding.open,
        },
        git = {
          unstaged = icons.git.unstaged, -- ✗
          staged = icons.git.staged, -- ✓
          -- unmerged  = '',
          renamed = icons.git.renamed, -- ➜
          untracked = icons.git.untracked, -- ★
          deleted = icons.git.deleted, -- 
          ignored = icons.git.ignored, -- ◌
        },
      },
    },
    group_empty = true,
  },
  --on_attach = on_attach,
  view = {
    width = 28,
    adaptive_size = false,
    --mappings = {
    --  list = {
    --    { key = 's',     action = '' },
    --    { key = '<C-s>', action = 'system_open' },
    --  },
    --},
  },
  update_focused_file = { enable = true },
})

vim.keymap.set('n', '<leader>e', '<Cmd>NvimTreeToggle<CR>', {
  desc = 'Toggle file explorer',
})
