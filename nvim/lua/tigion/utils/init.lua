local M = {}

function M.set_keymaps(keys)
  for _, key in ipairs(keys) do
    local lhs, rhs = key[1], key[2]
    local modes = key.mode or 'n'
    local desc = key.desc
    local expr = key.expr

    vim.keymap.set(modes, lhs, rhs, { desc = desc, expr = expr })
  end
end

return M
