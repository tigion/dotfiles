vim.pack.add({
  -- This plugin adds a powerful autopair to Neovim.
  'https://github.com/windwp/nvim-autopairs',

  -- This plugin uses treesitter to auto close and auto rename html tags in Neovim.
  'https://github.com/windwp/nvim-ts-autotag',

  -- This plugin extends and creates a/i textobjects in Neovim.
  'https://github.com/nvim-mini/mini.ai',

  -- A Neovim plugin to quickly switch a word or pattern.
  'https://github.com/tigion/swap.nvim',
})

-- nvim-autopairs

require('nvim-autopairs').setup({
  disable_filetype = { 'TelescopePrompt', 'vim', 'snacks_picker_input', 'snacks_input' },
  check_ts = true, -- enable treesitter
  ts_config = {
    -- it will not add a pair on that treesitter filetype nodes:
    lua = { 'string' },
    javascript = { 'template_string' },
    -- don't check treesitter on filetypes:
    java = false,
  },
})

-- nvim-ts-autotag

require('nvim-ts-autotag').setup()

-- mini.ai

require('mini.ai').setup({
  mappings = {
    -- Next/last textobject mappings
    around_next = '',
    inside_next = '',
    around_last = '',
    inside_last = '',
  },
  n_lines = 200,
})

-- swap.nvim

require('swap').setup({
  all = {
    modules = { 'opposites', 'chains', 'cases', 'todos' },
  },
  opposites = {
    words = {
      ['ja'] = 'nein',
    },
    words_by_ft = {},
  },
  chains = {
    words = {
      { 'foo', 'bar', 'baz', 'qux' },
    },
    words_by_ft = {
      asciidoc = {
        { '[NOTE]', '[TIP]', '[IMPORTANT]', '[WARNING]', '[CAUTION]' }, -- AsciiDoc admonitions (block)
        { 'NOTE:', 'TIP:', 'IMPORTANT:', 'WARNING:', 'CAUTION:' }, -- AsciiDoc admonitions (line)
      },
      markdown = {
        { '[!NOTE]', '[!TIP]', '[!IMPORTANT]', '[!WARNING]', '[!CAUTION]' }, -- Markdown (GitHub) alerts
      },
    },
  },
  cases = {
    types = { 'snake', 'screaming_snake', 'camel', 'pascal' },
  },
  notify = {
    found = false,
    not_found = true,
  },
})

vim.keymap.set('n', '<Leader>i', function() require('swap').switch() end, { desc = 'Swap word' })
