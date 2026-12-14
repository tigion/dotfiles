return {
  settings = {
    Lua = {
      -- runtime = {
      --   version = 'LuaJIT',
      -- },
      diagnostics = {
        globals = { "vim" },
      },
      workspace = {
        library = vim.api.nvim_get_runtime_file("lua", true),
        -- library = {
        --   vim.fn.expand("$VIMRUNTIME/lua"),
        --   vim.fn.expand("$XDG_CONFIG_HOME") .. "/nvim/lua",
        -- },
      },
      completion = {
        callSnippet = 'Replace',
      },
      hint = {
        enable = true, -- necessary
      },
    },
  },
}
