-- options.lua
vim.opt.encoding = "utf-8"
vim.opt.fileencoding = "utf-8"
-- vim.opt.fileencodings = "iso-2022-jp,euc-jp,sjis,utf-8"
vim.opt.fileencodings = "utf-8,euc-jp,sjis"
vim.opt.fileformats = "unix,dos,mac"
vim.opt.clipboard:append { 'unnamedplus' }
vim.opt.helplang = "ja", "en"
vim.opt.mouse = "a"
vim.opt.number = true
vim.opt.showtabline = 2
vim.opt.ruler = true
vim.opt.hlsearch = true
vim.opt.incsearch = true
vim.opt.smartcase = true
vim.syncmaxcol = 200
vim.opt.list = true
vim.opt.listchars = "eol:$,tab:»-,trail:_,nbsp:+"
vim.opt.cursorline = false
vim.opt.cursorcolumn = false
vim.opt.backup = false
vim.opt.undofile = false
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.autoread = true
vim.opt.showcmd = true
vim.opt.cmdheight = 2
vim.opt.laststatus = 2
vim.opt.ambiwidth = 'double'
vim.opt.autochdir = true
vim.opt.signcolumn = 'yes'
vim.opt.hidden = true
vim.opt.backup = false
vim.opt.swapfile = false
vim.opt.wrap = true
vim.opt.winblend = 5
vim.opt.showmatch = true
vim.opt.visualbell = true
vim.opt.autoindent = true
vim.opt.smartindent = true

-- ポップアップウィンドウ透過設定
vim.opt.termguicolors = true
vim.opt.winblend = 30 -- ウィンドウの不透明度
vim.opt.pumblend = 30 -- ポップアップメニューの不透明度

-- GUI Only
-- vim.opt.guifont = { "HackGen35 Console NF:h11" }
-- vim.opt.guifontwide = { "HackGen35 Console NF:h11" }
vim.opt.guifont = { "UDEV Gothic 35NF:h12" }
vim.opt.guifontwide = { "UDEV Gothic 35NF:h12" }
-- vim.opt.guifont = { "JetBrains Mono:h12" }
-- vim.opt.guifontwide = { "JetBrains Mono NL:h12" }

-- {{{ Globals
local alpha_lower = 'abcdefghijklmnopqrstuvwxyz'
local alpha_upper = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ'
local digits = '0123456789'
local alpha_all = alpha_lower .. alpha_upper
local alnum = alpha_all .. digits
-- }}}

-- {{{ ClearRegs
local function clear_regs()
  local registers = alnum .. "/"
  for r in registers:gmatch(".") do
    vim.fn.setreg(r, {})
  end
end

-- Define the ClearRegs command
vim.api.nvim_create_user_command("ClearRegs", clear_regs, {})

-- Automatically clear registers on VimEnter, but only once
vim.api.nvim_create_autocmd("VimEnter", {
  callback = clear_regs,
  once = true,
})
-- }}}

