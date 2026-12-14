vim.pack.add({
  -- This plugin adds a color scheme to Neovim.
  'https://github.com/folke/tokyonight.nvim',
})

require('tokyonight').setup({
  style = 'moon', -- moon, night, (storm, day)
  transparent = false,
  styles = {
    -- dark, transparent or normal
    sidebars = 'transparent',
    floats = 'dark',
  },
  lualine_bold = true,
  on_colors = function(colors)
    -- Use the darker backgrounds of 'night' style in 'moon'.
    colors.bg = '#1a1b26'
    colors.bg_dark = '#16161e'
    colors.bg_highlight = '#292e42'
    -- Use a more grayish comment.
    colors.comment = '#626784'
  end,
  on_highlights = function(hl, c)
    --      #1e1f2c / hsl(234, 18.75%, 14.55%)
    --      #1c1d29 / hsl(235, 18.75%, 13.55%)
    -- bg = #1a1b26 / hsl(235, 18.75%, 12.55%)
    --      #181923 / hsl(235, 18.75%, 11.55%)
    --      #161720 / hsl(235, 18.75%, 10.55%)
    --      #14151d / hsl(235, 18.75%,  9.55%)
    --      #12121a / hsl(235, 18.75%,  8.55%)

    -- darker bg_float variants
    local bg_float1 = c.bg_float
    local bg_float2 = '#161720'
    local bg_float3 = '#12121a'

    -- Neovim logo colors
    -- default blue: '#3791D4', green: '#54A23D'
    hl.NeovimLogoColorBlue = { fg = '#518EC3' }
    hl.NeovimLogoColorGreen = { fg = '#609C4D' }

    -- Colorscheme (tokyonight moon(night))
    hl.WinSeparator = { fg = c.bg_highlight }
    hl.healthSectionDelim = { fg = c.bg_dark, bg = c.fg_dark }

    -- blink.cmp
    hl.BlinkCmpSource = { fg = c.comment }
    hl.BlinkCmpDoc.bg = bg_float2
    hl.BlinkCmpDocBorder = { fg = c.comment, bg = hl.BlinkCmpDoc.bg }
    hl.BlinkCmpDocSeparator = hl.BlinkCmpDocBorder

    -- Snacks.picker
    hl.SnacksPicker = { fg = c.fg, bg = bg_float2 }
    hl.SnacksPickerTitle = { fg = bg_float2, bg = c.blue }
    -- hl.SnacksPickerBorder = { fg = c.blue, bg = bg_float2 }
    hl.SnacksPickerBorder = { fg = bg_float2, bg = bg_float2 }
    hl.SnacksPickerPreviewVisual = { fg = c.fg, bg = c.red }
    hl.SnacksPickerInput = { fg = c.fg, bg = bg_float1 }
    hl.SnacksPickerInputTitle = { fg = bg_float1, bg = c.orange }
    -- hl.SnacksPickerInputBorder = { fg = c.orange, bg = bg_float1 }
    hl.SnacksPickerInputBorder = { fg = bg_float1, bg = bg_float1 }
    hl.SnacksPickerPreview = { fg = c.fg, bg = bg_float3 }
    hl.SnacksPickerPreviewTitle = { fg = bg_float3, bg = c.magenta }
    -- hl.SnacksPickerPreviewBorder = { fg = c.magenta, bg = bg_float3 }
    hl.SnacksPickerPreviewBorder = { fg = bg_float3, bg = bg_float3 }
    hl.SnacksPickerBoxTitle = { fg = bg_float1, bg = c.orange }
    hl.SnacksPickerBoxBorder = { fg = bg_float1, bg = bg_float1 }
    -- hl.SnacksPickerBoxBorder = { fg = c.blue, bg = bg_float1 }

    -- NvimTree
    hl.NvimTreeExecFile = { fg = c.red }
  end,
})

vim.cmd.colorscheme('tokyonight')
