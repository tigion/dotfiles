vim.pack.add({
  -- This plugin adds a performant completion to Neovim.
  -- Docs: https://cmp.saghen.dev/
  { src = 'https://github.com/saghen/blink.cmp', version = vim.version.range('v1.*') },

  -- Dependencies
  'https://github.com/rafamadriz/friendly-snippets',
})

require('blink.cmp').setup({
  keymap = {
    preset = 'enter',
    ['<C-y>'] = { 'select_and_accept' },
    ['<C-k>'] = { 'select_prev', 'fallback' },
    ['<C-j>'] = { 'select_next', 'fallback' },
  },

  completion = {
    list = {
      selection = {
        -- No preselect for cmdline mode
        preselect = function(ctx) return ctx.mode ~= 'cmdline' end,
        -- No preselect for cmdline mode and snippet placeholders
        -- preselect = function(ctx)
        --   return ctx.mode ~= 'cmdline' and not require('blink.cmp').snippet_active({ direction = 1 })
        -- end,
        auto_insert = true,
      },
    },
    menu = {
      border = 'rounded',
      draw = {
        treesitter = { 'lsp' },
        columns = {
          { 'kind_icon' },
          { 'label', 'label_description', gap = 1 },
          { 'kind', 'source_name', gap = 1 },
        },
        -- NOTE: Columns for the cmdline are directly configured
        --       in `cmdline.menu.draw.columns`.
        --
        -- columns = function(ctx)
        --   if ctx.mode == 'cmdline' then
        --     return {
        --       { 'label', 'label_description', gap = 1 },
        --     }
        --   end
        --   return {
        --     { 'kind_icon' },
        --     { 'label', 'label_description', gap = 1 },
        --     { 'kind', 'source_name', gap = 1 },
        --   }
        -- end,
      },
    },
    documentation = {
      auto_show = true,
      window = {
        border = 'rounded',
      },
    },
  },

  fuzzy = {
    -- sorts = { 'exact', 'score', 'sort_text' },
  },

  sources = {
    default = { 'lsp', 'path', 'snippets', 'buffer', 'omni' }, -- 'copilot' requires `blink-copilot`
    providers = {
      buffer = {
        min_keyword_length = 2,
      },
      cmdline = {
        -- Only needed if `cmdline.completion.menu.auto_show` is set to `true`
        -- min_keyword_length = function(ctx)
        --   -- only applies when typing a command, doesn't apply to arguments
        --   return ctx.mode == 'cmdline' and string.find(ctx.line, ' ') == nil and 2 or 0
        -- end,
      },
      -- copilot = {
      --   name = 'copilot',
      --   module = 'blink-copilot',
      --   score_offset = 100,
      --   async = true,
      -- },
    },
  },

  appearance = {
    kind_icons = require('tigion.core.icons').code,
  },

  cmdline = {
    keymap = {
      ['<Tab>'] = { 'show', 'select_next' },
      -- ['<Enter>'] = { 'select_accept_and_enter', 'fallback' },
      ['<Enter>'] = { 'select_and_accept', 'fallback' },
    },
    -- completion = { menu = { auto_show = true } },
    completion = {
      menu = {
        -- auto_show = true,
        draw = {
          columns = {
            { 'label', 'label_description', gap = 1 },
          },
        },
      },
    },
  },

  -- Experimental signature help support
  signature = {
    enabled = false,
    window = {
      -- border = 'rounded',
      show_documentation = false,
    },
  },
})
