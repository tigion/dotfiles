vim.pack.add({
  -- This plugin adds git decorations and integrations to Neovim.
  'https://github.com/lewis6991/gitsigns.nvim',

  -- A Neovim plugin that provides VSCode-style diff rendering with two-tier
  -- highlighting, supporting both side-by-side and inline (unified) layouts.
  'https://github.com/esmuellert/codediff.nvim',
})

-- gitsigns.nvim

require('gitsigns').setup()

-- show/navigate git hunks
vim.keymap.set('n', '<Leader>gp', '<Cmd>Gitsigns preview_hunk<CR>', { desc = 'Preview git hunk (popup)' })
vim.keymap.set('n', '<Leader>gP', '<Cmd>Gitsigns preview_hunk_inline<CR>', { desc = 'Preview git hunk (inline)' })
vim.keymap.set('n', '[g', '<Cmd>Gitsigns prev_hunk<CR>', { desc = 'Prev git hunk' })
vim.keymap.set('n', ']g', '<Cmd>Gitsigns next_hunk<CR>', { desc = 'Next git hunk' })
vim.keymap.set('n', '<Leader>gl', '<Cmd>Gitsigns setloclist<CR>', { desc = 'Show git hunks in location list' })
-- stage/unstage/reset git hunks
vim.keymap.set('n', '<Leader>gs', '<Cmd>Gitsigns stage_hunk<CR>', { desc = 'Stage git hunk' })
vim.keymap.set('n', '<Leader>gu', '<Cmd>Gitsigns undo_stage_hunk<CR>', { desc = 'Unstage git hunk' })
vim.keymap.set('n', '<Leader>gR', '<Cmd>Gitsigns reset_hunk<CR>', { desc = 'Reset git hunk' })
-- diff
vim.keymap.set('n', '<Leader>gd', '<Cmd>Gitsigns diffthis<CR>', { desc = 'Show git diff' })

-- codediff.nvim

require('codediff').setup()

vim.keymap.set('n', '<Leader>cd', '<Cmd>CodeDiff<CR>', { desc = 'Show git diff' })
