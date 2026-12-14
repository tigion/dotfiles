local M = {}

---Toggles line numbers between absolute, relative and off.
function M.line_numbers()
  if vim.wo.number then
    if vim.wo.relativenumber then vim.wo.number = false end
    vim.wo.relativenumber = not vim.wo.relativenumber
  else
    vim.wo.number = true
  end
end

---Toggles diagnostics globally.
function M.diagnostics() vim.diagnostic.enable(not vim.diagnostic.is_enabled()) end

---Clears search highlights, diff, multicursor cursors and redraws the screen.
---Ctrl-L replacement. See `nvim --clean` and `:map <C-L>` for original mapping.
local multicursor_ns = vim.api.nvim_create_namespace('nvim.multicursor')
function M.clear()
  -- Clear search highlights
  vim.cmd.nohlsearch()
  -- Clear diff
  vim.cmd.diffupdate()
  -- Clear multicursor cursors
  vim.api.nvim_buf_clear_namespace(0, multicursor_ns, 0, -1)
  -- Redraw screen
  vim.cmd.redraw({ bang = true })
end

return M
