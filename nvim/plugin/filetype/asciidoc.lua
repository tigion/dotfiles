-- Build after installation or update
vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == 'nvim-asciidoc-preview' and (kind == 'install' or kind == 'update') then
      if not ev.data.active then vim.cmd.packadd('nvim-asciidoc-preview') end
      -- 'cd server && npm install --omit=dev --no-save'
      vim.system({ 'npm', 'install', '--omit=dev', '--no-save' }, { cwd = ev.data.path .. '/server' }):wait()
    end
  end,
})

vim.pack.add({
  -- This plugin adds a simple AsciiDoc preview while editing AsciiDoc
  -- documents to Neovim.
  {
    src = 'https://github.com/tigion/nvim-asciidoc-preview',
    load = false,
  },
})

vim.api.nvim_create_autocmd('FileType', {
  pattern = 'asciidoc',
  callback = function()
    vim.cmd.packadd('nvim-asciidoc-preview')

    require('asciidoc-preview').setup({
      server = {
        -- port = 11234,
        -- hostname = '127.0.0.1',
        converter = 'js', -- js or cmd
      },
      preview = {
        --   position = 'current',
        use_asciidoctor_configs = false,
      },
    })
  end,
})
