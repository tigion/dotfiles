vim.pack.add({
  -- This plugin is an icon provider to Neovim.
  'https://github.com/nvim-mini/mini.icons',
})

require('mini.icons').setup({
  file = {
    ['.prettierrc'] = { glyph = '' },
    -- config = { glyph = '󰒓', hl = 'MiniIconsCyan' },
  },
  extension = {
    -- conf = { glyph = '󰒓', hl = 'MiniIconsGray' },
  },
  filetype = {
    sh = { glyph = '' },
    kitty = { glyph = '󰒓', hl = 'MiniIconsGray' },
    ghostty = { glyph = '󰒓', hl = 'MiniIconsGray' },
  },
})

MiniIcons.mock_nvim_web_devicons()
