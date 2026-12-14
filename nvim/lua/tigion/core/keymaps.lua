-- KEYMAPS --
--
-- See `:h vim.keymap.set()`, `:h mapping`, `:h keycodes`

-- NOTE: `:h <Cmd>`, `:h :` for more info
-- - The <Cmd> pseudokey begins a "command mapping", which executes the command
--   directly without changing modes. `:...<CR>` -> `<Cmd>...<CR>`
-- - <Cmd> avoids mode-changes (unlike ":") it does not triggers
--   `CmdlineEnter` and `CmdlineLeave` events. This helps performance.
-- - Whit <Cmd> the command is not echo'ed, no need for `silent = true`.
-- - <Cmd> commands must terminate, that is, they must be followed by <CR>.

local keymap = vim.keymap

local toggle = require('tigion.utils.toggle')

-- Keyboard scpecific
--
-- NOTE: Some special prev/next keymaps for a German keyboard layout.
--       - `ü`, `+` -> `[`, `]`
--       - `Ü`, `Ä` -> `{`, `}` (for `*` the default behaviour is used)
--
-- Exchanges the meaning of the characters `ü+ÜÄ` to `[]{}` in Normal mode.
vim.o.langmap = 'ü[+]Ü{Ä}'
-- The following remaps are necessary for the special keymaps.
vim.keymap.set('n', 'ü', '[', { remap = true })
vim.keymap.set('n', 'üü', '[[', { remap = true })
vim.keymap.set('n', 'Ü', '{', { remap = true })
vim.keymap.set('n', 'Ä', '}', { remap = true })

-- Options ---------------------------------------------------------------------
-- NOTE:
-- Set global and local option:     `:set`,       `vim.o`,      `vim.opt`
-- Set only local no global option: `:setlocal`,  `vim.[w|b]o`, `vim.opt_local`
-- Set only global no local option: `:setglobal`, `vim.og`,     `vim.opt_global`
-- vim.o      ... string
-- vim.opt    ... table

-- Global options
keymap.set('', '<F7>', '<Cmd>set wrap!<CR>', { desc = 'Toggle line wrap' })
keymap.set('', '<F8>', '<Cmd>set relativenumber!<CR>', { desc = 'Toggle relative line numbers' })
keymap.set('', '<F9>', '<Cmd>set number!<CR>', { desc = 'Toggle line numbers' })
keymap.set('', '<F10>', '<Cmd>set spell!<CR>', { desc = 'Toggle spell checking' })

-- Local options
keymap.set('n', '<Leader>tow', '<Cmd>setlocal wrap!<CR>', { desc = 'Toggle line wrap (local)' })
keymap.set('n', '<Leader>ton', require('tigion.utils.toggle').line_numbers, { desc = 'Toggle line numbers (local)' })
keymap.set('n', '<Leader>tos', '<Cmd>setlocal spell!<CR>', { desc = 'Toggle spell checking (local)' })

-- Goodies ---------------------------------------------------------------------

-- Ctrl-L replacement. See `nvim --clean` and `:map <C-L>` for original mapping.
local multicursor_ns = vim.api.nvim_create_namespace('nvim.multicursor')
vim.keymap.set('n', '<Esc><Esc>', function()
  -- Clear search highlights
  vim.cmd.nohlsearch()
  -- Clear diff
  vim.cmd.diffupdate()
  -- Clear multicursor cursors
  vim.api.nvim_buf_clear_namespace(0, multicursor_ns, 0, -1)
  -- Redraw screen
  vim.cmd.redraw({ bang = true })
end, { desc = 'Clear highlights, diff, multicursors and redraw' })

keymap.set('i', 'jj', '<Esc>', { desc = 'Exit insert mode' })
keymap.set('i', 'jk', '<Esc><Cmd>w<CR>', { desc = 'Exit insert mode and save' })
keymap.set('i', '<C-c>', '<Esc>', { desc = 'Exit insert mode' })
-- keymap.set('n', '<Leader>e', ':Lexplore<CR>', { desc = 'Toggle file explorer' }) -- open vim file manager

-- keymap.set('n', '*', '*N', { desc = 'Search and go back to initial word' })
-- keymap.set('n', '*', '*<C-o>', { desc = 'Search and go back to initial word' })

-- Addons ----------------------------------------------------------------------

keymap.set({ 'n', 'v' }, '<Leader>cd', require('tigion.addons.debug').add_dbg_msg, { desc = 'Debug word under cursor' })

keymap.set(
  { 'n', 'v' },
  '<Leader>ay',
  function() require('tigion.addons.context').copy({ notify = true }) end,
  { desc = 'Copy context' }
)

-- Navigation ------------------------------------------------------------------

-- Diagnostics
keymap.set('n', '<Leader>td', toggle.diagnostics, { desc = 'Toggle diagnostics globally' })

-- Quickfix list
-- keymap.set('n', '<Leader>xq', '<Cmd>copen<CR>', { desc = 'Open quickfix list' })
keymap.set('n', '<Leader>xq', function()
  for _, win in pairs(vim.fn.getwininfo()) do
    if win['quickfix'] == 1 then
      vim.cmd.cclose()
      return
    end
  end
  vim.cmd.copen()
end, { desc = 'Toggle quickfix list' })
-- keymap.set('n', ']q', '<Cmd>cnext<CR>zz', { desc = 'Next quickfix' })
-- keymap.set('n', '<C-n>', '<Cmd>cnext<CR>zz', { desc = 'Next quickfix' })
-- keymap.set('n', '[q', '<Cmd>cprev<CR>zz', { desc = 'Prev quickfix' })
-- keymap.set('n', '<C-q>', '<Cmd>cprev<CR>zz', { desc = 'Prev quickfix' })

-- Location list
-- keymap.set('n', '<Leader>xl', '<Cmd>lopen<CR>', { desc = 'Open location list' })
keymap.set('n', '<Leader>xl', function()
  if vim.fn.getloclist(0, { winid = 0 }).winid == 0 then
    if not pcall(vim.cmd.lopen) then print('No location list available') end
  else
    vim.cmd.lclose()
  end
end, { desc = 'Toggle location list' })
-- keymap.set('n', ']l', '<Cmd>lnext<CR>zz', { desc = 'Next location' })
-- keymap.set('n', '[l', '<Cmd>lprev<CR>zz', { desc = 'Prev location' })

--- Selection ------------------------------------------------------------------

-- Select all
-- keymap.set('n', '<C-a>', 'gg<S-v>G', { desc = 'Select all' })
keymap.set('n', '<C-a>', '<Cmd>keepjumps normal! ggVG<CR>', { desc = 'Select all' })

-- Move selected lines up/down
keymap.set('x', 'J', ":m '>+1<CR>gv=gv") -- down
keymap.set('x', 'K', ":m '<-2<CR>gv=gv") -- up

-- Incremental selection with LSP or Treesitter
-- Outer node (parent)
vim.keymap.set({ 'x', 'o' }, '<CR>', function()
  if vim.treesitter.get_parser(nil, nil, { error = false }) then
    require('vim.treesitter._select').select_parent(vim.v.count1)
  else
    vim.lsp.buf.selection_range(vim.v.count1)
  end
end, { desc = 'Select parent (outer) node' })
-- Inner node (child)
vim.keymap.set({ 'x', 'o' }, '<BS>', function()
  if vim.treesitter.get_parser(nil, nil, { error = false }) then
    require('vim.treesitter._select').select_child(vim.v.count1)
  else
    vim.lsp.buf.selection_range(-vim.v.count1)
  end
end, { desc = 'Select child (inner) node' })

-- Manipulation ----------------------------------------------------------------

-- better identing (repeatable)
keymap.set('x', '<', '<gv', { desc = 'Decrease indent' })
keymap.set('x', '>', '>gv', { desc = 'Increase indent' })

-- dont affect register
keymap.set('n', 'x', '"_x') -- delete character without copying (register)
-- ('v', P') -> keymap.set('x', '<Leader>p', [["_dP]]) -- preserve highlight source

-- keep cursor position with line concatenation
-- keymap.set('n', 'J', 'mzJ`z')

-- Sustitute (search and replace)
keymap.set('n', '<Leader>ss', [[:%s/\v]], { desc = 'Substitute template' })
keymap.set('x', '<Leader>ss', [[:s/\v]], { desc = 'Substitute template' })
keymap.set(
  'n',
  '<Leader>sw',
  [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]],
  { desc = 'Substitute current word' }
)

-- increment/decrement numbers
keymap.set('n', '<Leader>_', '<C-a>', { desc = 'Increment number' }) -- increment
keymap.set('n', '<Leader>-', '<C-x>', { desc = 'Decrement number' }) -- decrement

-- Switch word under cursor to opposite word
-- keymap.set('n', '<Leader>i', addons.switch_word_to_opposite_word, { desc = 'Switch to opposite word' })

-- Buffers ---------------------------------------------------------------------

keymap.set('n', '[b', '<Cmd>bprevious<CR>', { desc = 'Prev Buffer' })
keymap.set('n', ']b', '<Cmd>bnext<CR>', { desc = 'Next Buffer' })

-- Tabs ------------------------------------------------------------------------

keymap.set('n', '[t', '<Cmd>tabprevious<CR>', { desc = 'Prev Tab' })
keymap.set('n', ']t', '<Cmd>tabnext<CR>', { desc = 'Next Tab' })

-- Windows ---------------------------------------------------------------------

-- Split window
keymap.set('n', 'sh', '<Cmd>split<CR>', { desc = 'Split window horizontally' })
keymap.set('n', 'sv', '<Cmd>vsplit<CR>', { desc = 'Split window vertically' })

-- Switch window
-- - Deactivated, because it is handled by `nvim-tmux-navigation` plugin.
-- keymap.set('n', '<C-Space', '<C-w>w', { desc = 'Go to next window' })
-- keymap.set('', '<C-h>', '<C-w>h', { desc = 'Go to left window' })
-- keymap.set('', '<C-j>', '<C-w>j', { desc = 'Go to lower window' })
-- keymap.set('', '<C-k>', '<C-w>k', { desc = 'Go to upper window' })
-- keymap.set('', '<C-l>', '<C-w>l', { desc = 'Go to right window' })

-- Resize window
keymap.set('n', '<C-w><Left>', '<Cmd>vertical resize -2<CR>', { desc = 'Decrease window width' })
keymap.set('n', '<C-w><Down>', '<Cmd>resize -2<CR>', { desc = 'Decrease window height' })
keymap.set('n', '<C-w><Up>', '<Cmd>resize +2<CR>', { desc = 'Increase window height' })
keymap.set('n', '<C-w><Right>', '<Cmd>vertical resize +2<CR>', { desc = 'Increase window width' })

-- Terminal --------------------------------------------------------------------

keymap.set('t', 'jk', '<C-\\><C-n>', { desc = 'Exit terminal mode' })
keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- Other -----------------------------------------------------------------------

-- Help for word under cursor (lua: vim.fn.expand('<cword>'))
keymap.set('n', '<Leader>K', [[:help <C-r><C-w><CR>]], { desc = 'Help for word under cursor' })

-- Inspect (Treesitter) highlights (under cursor)
keymap.set('n', '<Leader>ui', '<Cmd>Inspect<CR>', { desc = 'Inspect Pos' })
keymap.set('n', '<Leader>uI', '<Cmd>InspectTree<CR>', { desc = 'Inspect Tree' })
