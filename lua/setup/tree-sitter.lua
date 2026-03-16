-- tree-sitter
require 'nvim-treesitter.configs'.setup {
  -- ensure_installed = "all",
  highlight = {
    -- 無効化リスト
    disable = {
      'lua',
    },
    indent = {
      enable = true, -- tree-sitterによるインデント
    }
  },
}
