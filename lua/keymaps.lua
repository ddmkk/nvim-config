-- keymaps.lua

vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.keymap.set('n', "<F1>", ":e $MYVIMRC<CR>")
vim.keymap.set('n', "<F5>", ":source $MYVIMRC<CR>")

vim.keymap.set('n', "j", "gj")
vim.keymap.set('n', "k", "gk")
vim.keymap.set('n', "gj", "j")
vim.keymap.set('n', "gk", "k")

vim.keymap.set('i', 'jj', '<ESC>')
vim.keymap.set('i', "<C-C>", "<ESC>")
vim.keymap.set('n', '<ESC><ESC>', ':<C-u>set nohlsearch<CR>')


--[[
Terminal
]]
-- Termninalをvscodeのように現在のウィンドウの下に開く
vim.api.nvim_create_autocmd({ 'TermOpen' }, {
  command = 'startinsert',
})
-- 常にインサートモードで開く（水平分割）
vim.api.nvim_create_user_command('T', 'sp | wincmd j | resize 10 | terminal <args>', { nargs = '*' })
vim.keymap.set('n', 'T', ':T<CR>', { noremap = true })

-- 常にインサートモードで開く（垂直分割）
vim.api.nvim_create_user_command('TS', 'vs | wincmd j | resize 100 | terminal <args>', { nargs = '*' })
vim.keymap.set('n', 'TS', ':TS<CR>', { noremap = true })

-- インサートモードからの離脱をマッピング
vim.keymap.set('t', '<space>q', '<C-\\><C-n>', { silent = true })
