local M = {}

local ns = vim.api.nvim_create_namespace('my_todo_highlight')

-- Tag -> Quellgruppe für die Farbe
local tags = {
  TODO = 'DiagnosticInfo',
  FIX = 'DiagnosticError',
  FIXME = 'DiagnosticError',
  HACK = 'DiagnosticWarn',
  NOTE = 'DiagnosticHint',
}

local function define_groups()
  for tag, source in pairs(tags) do
    local fg = vim.api.nvim_get_hl(0, { name = source, link = false }).fg
    vim.api.nvim_set_hl(0, 'MyTodoComments' .. tag, { fg = fg, reverse = true, bold = true })
    vim.api.nvim_set_hl(0, 'MyTodoComments' .. tag .. 'Text', { fg = fg, bg = fg, bold = true })
  end
end

local function highlight(buf)
  if not vim.api.nvim_buf_is_valid(buf) then return end
  vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)

  local ok, parser = pcall(vim.treesitter.get_parser, buf)
  if not ok or not parser then return end

  parser:parse(true)
  parser:for_each_tree(function(tree, ltree)
    local query = vim.treesitter.query.get(ltree:lang(), 'highlights')
    if not query then return end

    for id, node in query:iter_captures(tree:root(), buf) do
      local name = query.captures[id]
      if name == 'comment' or name == 'comment.documentation' then
        local start_row, start_col = node:range()
        local text = vim.treesitter.get_node_text(node, buf)
        local priority = 200 -- Above semantic tokens (125)

        for i, l in ipairs(vim.split(text, '\n', { plain = true })) do
          local lnum = start_row + i - 1
          local offset = (i == 1) and start_col or 0

          for s, tag, e in l:gmatch('()(%u+):()') do
            if tags[tag] then
              local line = vim.api.nvim_buf_get_lines(buf, lnum, lnum + 1, false)[1]

              vim.api.nvim_buf_set_extmark(buf, ns, lnum, offset + s - 1, {
                end_col = offset + e - 1,
                -- hl_group = tags[tag],
                hl_group = 'MyTodoComments' .. tag,
                priority = priority,
              })
              vim.api.nvim_buf_set_extmark(buf, ns, lnum, offset + e - 1, {
                end_col = offset + e,
                -- hl_group = tags[tag],
                hl_group = 'MyTodoComments' .. tag .. 'Text',
                priority = priority,
              })
              vim.api.nvim_buf_set_extmark(buf, ns, lnum, offset + e, {
                end_col = #line,
                hl_group = tags[tag],
                priority = priority,
              })
            end
          end
        end
      end
    end
  end)
end

function M.setup()
  define_groups()

  local group = vim.api.nvim_create_augroup('my_todo_highlight', { clear = true })

  vim.api.nvim_create_autocmd('ColorScheme', {
    group = group,
    callback = define_groups,
  })

  vim.api.nvim_create_autocmd({ 'BufEnter', 'TextChanged', 'InsertLeave' }, {
    group = group,
    callback = function(ev) highlight(ev.buf) end,
  })
end

return M
