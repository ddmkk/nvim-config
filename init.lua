print('init.lua start!')

require('plugins')
require('options')
require('keymaps')
require('autocmd')

-- 各プラグイン設定
require('setup.emmet')
require('setup.telescope')
require('setup.neo-tree')
require('setup.lsp')
require('setup.cmp')
require('setup.oil')
require('setup.toggleterm')
-- require('setup.close-buffers')

-- Colorscheme
require('nightfox').setup({
  options = {
    transparent = false,
    styles = {
      comments = 'NONE',
      conditionals = 'NONE',
      constants = 'NONE',
      functions = 'NONE',
      keywords = 'NONE',
      numbers = 'NONE',
      operators = 'NONE',
      preprocs = 'NONE',
      strings = 'NONE',
      types = 'NONE',
      valiables = 'NONE',
    }
  },
  groups = {
    all = {
      -- ▼HTML（JSX含む）のattributes,urlのスタイルを解除
      htmlArg = { style = 'NONE' },
      htmlString = { style = 'NONE' },
      ['@attribute'] = { style = 'NONE' },
      ['@tag.attribute'] = { style = 'NONE' },
      ['@property'] = { style = 'NONE' },
      ['@string.special.url'] = { style = 'NONE' },
      ['@text.uri'] = { style = 'NONE' },
    }
  }
})

require("tokyonight").setup({
  -- use the night style
  style = "storm",
  -- disable italic for functions
  styles = {
    comments = { italic = false },
    functions = {}
  },
  -- Change the "hint" color to the "orange" color, and make the "error" color bright red
  on_colors = function(colors)
    colors.hint = colors.orange
    colors.error = "#ff0000"
  end
})

-- vim.g.rasmus_italic_comments = false
-- vim.cmd [[colorscheme everforest]]
vim.cmd [[colorscheme nightfox]]
-- vim.cmd [[colorscheme tokyonight]]
-- vim.cmd [[colorscheme rasmus]]

-- 背景色を透過
-- vim.cmd('highlight Normal guibg=NONE ctermbg=NONE')
local highlight_group = {
  "Normal",
  "NormalNC",
  "LineNr",
  "Folded",
  "NonText",
  "SpecialKey",
  "VertSplit",
  "SignColumn",
  "Terminal",
  "EndOfBuffer",
  "NeoTreeNormal",
  "NeoTreeNormalNC",
  "NeoTreeVertSplit",
  "NeoTreeWinSeparator",
  "NeoTreeEndOfBuffer",
}
for _, group in ipairs(highlight_group) do
  vim.api.nvim_set_hl(0, group, { bg = "none", ctermbg = "none" })
end


local kana_converter = require("half2full_kana")

-- 2. Vimコマンドを定義する
-- `range`オプションを付けることで、行範囲（例: :1,5Zenkana）または
-- バッファ全体（例: :%Zenkana）に適用できます。
vim.api.nvim_create_user_command(
  "Zenkana",
  function(opts)
    -- opts.line1とopts.line2が範囲の開始行と終了行（rangeが指定された場合）
    kana_converter.convert_range(opts.line1, opts.line2)
  end,
  {
    desc = "半角カナを全角カナに一括変換する",
    range = true, -- コマンドが範囲指定を受け付けるようにする
    nargs = 0,    -- 引数は取らない
  }
)

print('end of init.lua!')
