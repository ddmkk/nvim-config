-- autocmd
-- Remove whitespace on save
vim.api.nvim_create_autocmd('BufWritePre', {
  pattern = "!*.md",
  command = ":%s/\\s\\+$//e"
})

-- Don't auto commenting new lines
vim.api.nvim_create_autocmd("BufEnter", {
  pattern = "*",
  command = "set fo-=c fo-=r fo-=o"
})

-- Restore cursor location when file is opened
vim.api.nvim_create_autocmd("BufReadPost", {
  pattern = { "*" },
  callback = function()
    vim.api.nvim_exec('silent! normal! g`"zv', false)
  end,
})

-- set file type Markdown
vim.api.nvim_create_autocmd({ "BufNewFile", "BufRead" }, {
  pattern = "*.{md,mdwn,mkd,mkdn,mark*}",
  command = "set filetype=markdown"
})

-- set file type Nunjucks
vim.api.nvim_create_autocmd({ "BufNewFile", "BufRead" }, {
  pattern = "*.{njk}",
  command = "set filetype=html.jinja"
})

-- auto reload file
vim.api.nvim_create_autocmd({ "WinEnter", "FocusGained", "BufEnter" }, {
  pattern = "*",
  command = "checktime"
})

vim.api.nvim_create_user_command('Here', 'cd %:h', {})

-- Reference highlight
vim.cmd [[
set updatetime=500
highlight LspReferenceText  cterm=underline ctermfg=1 ctermbg=8 gui=underline guifg=#A00000 guibg=#104040
highlight LspReferenceRead  cterm=underline ctermfg=1 ctermbg=8 gui=underline guifg=#A00000 guibg=#104040
highlight LspReferenceWrite cterm=underline ctermfg=1 ctermbg=8 gui=underline guifg=#A00000 guibg=#104040
augroup lsp_document_highlight
  autocmd!
  autocmd CursorHold,CursorHoldI * lua vim.lsp.buf.document_highlight()
  autocmd CursorMoved,CursorMovedI * lua vim.lsp.buf.clear_references()
augroup END
]]

-- ime off
-- インサートモード解除時に半角英数に戻す
vim.cmd [[
if executable('zenhan') " neovim-qt
  autocmd InsertLeave * :call system('zenhan 0')
  autocmd CmdlineLeave * :call system('zenhan 0')
else " wsl neovim
  let &shell='/usr/bin/bash --login'
  autocmd InsertLeave * :call system('${zenhan} 0')
  autocmd CmdlineLeave * :call system('${zenhan} 0')
endif
]]

-- 全角スペースをハイライト表示
vim.api.nvim_create_augroup('extra-whitespace', {})
vim.api.nvim_create_autocmd({ 'VimEnter', 'WinEnter' }, {
  group = 'extra-whitespace',
  pattern = { '*' },
  command = [[call matchadd('ExtraWhitespace', '[　]')]]
})
vim.api.nvim_create_autocmd({ 'ColorScheme' }, {
  group = 'extra-whitespace',
  pattern = { '*' },
  command = [[highlight default ExtraWhitespace ctermbg=202 ctermfg=202 guibg=red]]
})

-- %での移動を強化 HTMLで対応するタグにジャンプ可能に 
-- @XXX この設定は古のvim設定の為、neovimにはそぐわない。似たような機能はnvim-treesitterやvim-matchupで代用する
-- vim.cmd [[
--   source $VIMRUNTIME/macros/matchit.vim
-- ]]
