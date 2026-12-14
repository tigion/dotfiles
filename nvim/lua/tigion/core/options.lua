-- OPTIONS --

-- NOTE:
-- Set global and local option:     `:set`,       `vim.o`,      `vim.opt`
-- Set only local no global option: `:setlocal`,  `vim.[w|b]o`, `vim.opt_local`
-- Set only global no local option: `:setglobal`, `vim.og`,     `vim.opt_global`
-- vim.o   ... string
-- vim.opt ... table

-- Set <space> as the leader key
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-------------------------------------------

local opt = vim.opt

-- Title
opt.title = true
opt.titlestring = [[%{v:progname} ┊ %t]]

-- Colors & Transparency
opt.termguicolors = true
-- opt.background = 'dark' -- default 'dark'
-- opt.pumblend = 0 -- default 0
-- opt.winblend = 0 -- default 0

-- Undercurl
vim.cmd([[let &t_Cs = "\e[4:3m"]])
vim.cmd([[let &t_Ce = "\e[4:0m"]])

-- Cursor
opt.cursorline = true
opt.guicursor = {
  'n-v-c:block-blinkwait700-blinkon400-blinkoff250',
  'i-ci:ver25-blinkwait700-blinkon400-blinkoff250',
  'r:hor20',
}

-- Line numbers
opt.number = true
opt.relativenumber = true
opt.signcolumn = 'yes'

-- Windows / Splits
opt.splitbelow = true -- Open horizontal splits below
opt.splitright = true -- Open vertical splits right

-- Line wrapping
opt.wrap = false
opt.linebreak = true
opt.smoothscroll = true

-- Indentation
opt.tabstop = 2
opt.shiftwidth = 0  -- 0: use tabstop
opt.softtabstop = -1 -- -1: use shiftwidth
opt.expandtab = true
opt.breakindent = true
-- opt.autoindent = true -- default true
-- opt.smarttab = true -- default true
-- opt.smartindent = false -- default false

-- Search
opt.hlsearch = true
opt.incsearch = true
opt.ignorecase = true
opt.smartcase = true
opt.inccommand = 'split'

-- Folding
opt.foldmethod = 'expr'
opt.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
opt.foldtext = ''
opt.foldlevel = 99 -- Start with all folds open
-- opt.foldcolumn = '0' -- default '0'
-- opt.foldlevelstart = -1 -- default -1
opt.fillchars:append('foldopen:')
opt.fillchars:append('foldclose:')
opt.fillchars:append('foldsep:┊')

-- Undo / Swap
opt.undofile = true
opt.swapfile = false

-------------------------------------------

-- Clippboard
-- Deactivated: see autocmds.lua
-- opt.clipboard = 'unnamedplus'

-- Formatting
opt.formatoptions:append({ 'r' })

-- Spell checking
-- - "de": new German spelling
-- - "de_de": old and new German spelling
-- - "en": all English regions
-- - "en_us": American English
-- - "en_gb": British English
opt.spell = false
opt.spelllang = { 'de', 'en_us' }

-- UI
opt.fillchars:append('eob: ')
opt.laststatus = 3
opt.ruler = false
opt.scrolloff = 4
opt.showmode = false
-- opt.cmdheight = 1 -- default 1
-- opt.showcmd = true -- default true

-- File navigation
opt.path:append({ '**' }) -- Finding files - Search down into subfolders
opt.wildignore:append({
  '*/.git/*',
  '*/node_modules/*',
  '*/.venv/*',
  '*/venv/*',
  '*/__pycache__/*',
  '.DS_Store',
})

-- Keymaps / Timing
opt.timeout = true
opt.timeoutlen = 300

-- Performance
opt.updatetime = 50

-- Command-line completion
opt.wildmode = 'longest:full,full'

-- Invisible characters
opt.list = true
opt.listchars = {
  tab = '→ ',
  trail = '·',
  nbsp = '␣',
}
