vim.g.mapleader = ' '
vim.opt.autoread = true
vim.opt.backspace = "indent,eol,start"
vim.opt.breakindent = true
vim.opt.clipboard = 'unnamedplus'
vim.opt.colorcolumn = "80"
vim.opt.completeopt = "menuone,noinsert,noselect"
-- vim.opt.cursorline = true
vim.opt.expandtab = false
vim.opt.ignorecase = true
vim.opt.inccommand = "split"
vim.opt.iskeyword:append("-")
vim.opt.lazyredraw = true
vim.opt.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
vim.opt.mouse = ''
vim.opt.number = true
vim.opt.path:append("**")
vim.opt.relativenumber = true
vim.opt.scrolloff = 10
vim.opt.signcolumn = "yes"
vim.opt.smartcase = true
vim.opt.smartindent = true
vim.opt.spell = true
vim.opt.spelllang = 'en_us'
vim.opt.swapfile = false
vim.opt.tabstop = 8
vim.opt.undodir = vim.fn.expand '~/.local/state/nvim/undo/'
vim.opt.undofile = true
vim.opt.updatetime = 100
vim.opt.wildmenu = true
vim.opt.wildmode = "longest:full,full"
vim.opt.wrap = false
vim.opt.termsync = false

vim.cmd [[autocmd BufWritePost /home/void/.local/dox/notes/mds/*.md silent !sh '...' --backup <afile>:p]]

-- automatically continue comments when pressing Enter or opening a new line.
vim.cmd [[autocmd FileType * setlocal formatoptions+=cro ]]
vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    vim.opt_local.textwidth = 80
    vim.opt_local.formatoptions:append("tro")
  end,
})

vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function()
    vim.highlight.on_yank()
  end,
})

vim.api.nvim_set_hl(0, 'MiniStatuslineMode', {
  bold = false,
})

vim.api.nvim_create_autocmd({ 'BufRead', 'BufNewFile', 'BufEnter' }, {
  pattern = '/tmp/bash-*',
  callback = function()
    vim.opt_local.spell = true
    vim.opt_local.spelllang = 'en_us'
    vim.cmd 'syntax spell toplevel'
  end,
})

vim.api.nvim_create_autocmd('BufReadPost', {
  group = augroup,
  callback = function()
    local mark = vim.api.nvim_buf_get_mark(0, '"')
    local lcount = vim.api.nvim_buf_line_count(0)
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

vim.api.nvim_create_autocmd('BufWritePre', {
  group = augroup,
  callback = function()
    local dir = vim.fn.expand '<afile>:p:h'
    if vim.fn.isdirectory(dir) == 0 then
      vim.fn.mkdir(dir, 'p')
    end
  end,
})

vim.api.nvim_create_autocmd('FileType', {
  group = augroup,
  pattern = { 'javascript', 'typescript', 'json', 'html', 'css' },
  callback = function()
    vim.opt_local.tabstop = 2
    vim.opt_local.shiftwidth = 2
  end,
})

vim.api.nvim_create_user_command('W', 'w', {})

vim.api.nvim_set_hl(0, 'SpellBad', { undercurl = true, sp = '#DC322F' })
vim.api.nvim_set_hl(0, 'SpellCap', { undercurl = true, sp = '#B58900' })
vim.api.nvim_set_hl(0, 'SpellRare', { undercurl = true, sp = '#268BD2' })
vim.api.nvim_set_hl(0, 'SpellLocal', { undercurl = true, sp = '#2AA198' })

vim.api.nvim_create_autocmd("FileType", {
  pattern = "sh",
  callback = function(ev)
    local name = vim.api.nvim_buf_get_name(ev.buf)
    if not name:match("/bash%-fc[%-%.]") then return end
    vim.schedule(function()
      if not vim.api.nvim_buf_is_valid(ev.buf) then return end
      pcall(vim.treesitter.stop, ev.buf)
      vim.bo[ev.buf].syntax = "sh"
    end)
  end,
})

vim.o.signcolumn   = 'yes:1'
vim.o.statuscolumn = '%s%=%l%#LineNrSep#│%*'
vim.o.laststatus = 0
vim.o.cmdheight  = 1
vim.o.ruler      = true
vim.o.rulerformat = '%60(%=%f  %l:%c %m%)'
vim.o.showmode   = false
vim.o.showcmd    = false
vim.o.statusline = '%=%F  %l:%c %m'
vim.o.fillchars  = 'eob:~,vert:│,stl: ,stlnc: '

-- vim.opt.foldmethod = "expr"
-- vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"  -- or use "indent" if you don't use Treesitter
-- vim.opt.foldlevelstart = 99  -- open all folds when a file loads
-- vim.opt.foldenable = true

vim.opt.foldmethod = "indent"
vim.opt.foldlevelstart = 99
