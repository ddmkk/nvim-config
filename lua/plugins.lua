-- plugins.lua

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require('lazy').setup({

  -- utility
  -- "nvim-lua/plenary.nvim",

  -- color scheme
  "EdenEast/nightfox.nvim",
  -- "kvrohit/rasmus.nvim",
  -- "sainnhe/everforest",
  "folke/tokyonight.nvim",
  -- "navarasu/onedark.nvim",

  -- help
  "vim-jp/vimdoc-ja",
  
  -- Comment
  {
    "numToStr/Comment.nvim",
    config = function()
      require('Comment').setup()
    end
  },

  -- Emmet
  {
    "mattn/emmet-vim",
    lazy = true,
    event = 'InsertEnter',
    --[[
    config = function()
      vim.g.user_emmet_leader_key = '<C-e>'
      vim.g.user_emmet_settings = {
        variables = {
          lang = 'ja',
        },
        html = {
          comment_type = 'lastonly'
        }
      }
    end
    ]]
  },

  -- lualine
  {
    "nvim-lualine/lualine.nvim",
    config = function()
      require('lualine').setup()
    end
  },

  -- tabline
  {
    "kdheepak/tabline.nvim",
    config = function()
      require('tabline').setup()
      vim.keymap.set("n", "<C-Right>", ":bnext<CR>")
      vim.keymap.set("n", "<C-Left>", ":bprevious<CR>")
    end
  },

  -- indent
  {
    "echasnovski/mini.indentscope",
    config = function()
      require("mini.indentscope").setup({
        symbol = "|"
      })
    end
  },

  -- icons
  {
    "nvim-tree/nvim-web-devicons",
    lazy = true
  },

  -- telescope
  { "nvim-telescope/telescope.nvim" },
  { "nvim-telescope/telescope-file-browser.nvim" },

  -- lsp
  { "neovim/nvim-lspconfig" },
  { "williamboman/mason.nvim" },
  { "williamboman/mason-lspconfig.nvim" },
  { "folke/trouble.nvim" },

  -- cmp
  { "hrsh7th/nvim-cmp" },
  { "hrsh7th/cmp-nvim-lsp" },
  { "hrsh7th/cmp-buffer" },
  { "hrsh7th/cmp-path" },
  { "hrsh7th/cmp-cmdline" },
  { "hrsh7th/cmp-vsnip" },
  { "hrsh7th/vim-vsnip" },
  { "yutkat/cmp-mocword" },

  -- snippets
  -- { "L3MON4D3/LuaSnip" },
  -- { "rafamadriz/friendly-snippets" },
  -- { "saadparwaiz1/cmp_luasnip" },

  -- tree-sitter
  -- { "nvim-treesitter/nvim-treesitter" },
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      local configs = require("nvim-treesitter.configs")

      configs.setup({
        ensure_installed = { "lua", "vim", "javascript", "typescript", "html", "php", "python", "ruby", "css", "astro" },
        sync_install = false,
        highlight = { enable = true, debug = true },
        indent = { enable = true },
        textobjects = {
          select = {
            enable = true
          },
          move = {
            enable = true
          },
        },
      })
    end,
  },

  -- syntax stylus
  "vio/vim-stylus",

  -- syntax pug
  "seletskiy/vim-pug",

  -- syntax nunjucks
  "Glench/Vim-jinja2-Syntax",

  -- syntax Smarty
  "vim-scripts/smarty.vim",

  -- neo-tree
  {
    "nvim-neo-tree/neo-tree.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons", -- not strictly required, but recommended
      "MunifTanjim/nui.nvim",
    },
    lazy = false,
    opts = {
      filesystem = {
        filtered_items = {
          hide_dotfiles = false
        },
        -- カレントディレクトリ自動変更
        bind_to_cwd = false
      }
    }
  },

  -- oil
  {
    'stevearc/oil.nvim',
    opts = {},
    dependencies = { "nvim-tree/nvim-web-devicons" }
  },

  -- mark
  {
    "chentoast/marks.nvim",
    config = function()
      require 'marks'.setup {
        default_mappings = true,
        builtin_marks = { ".", "<", ">", "^" },
      }
    end
  },

  -- Preview Markdown
  {
    "kannokanno/previm",
    dependencies = {
      "tyru/open-browser.vim",
    },
    lazy = false,
    config = function()
      vim.g.previm_open_cmd = ''
      -- $B%j%"%k%?%$%`$GH?1G(B
      vim.g.previm_enable_realtime = 1
      vim.keymap.set("n", "<space>po", ":<C-u>PrevimOpen<CR>")
    end
  },

  -- surround
  {
    "tpope/vim-surround",
    config = function()
      vim.cmd [[
        let g:surround_{char2nr("-")} = "<p>\r</p>"
      ]]
    end
  },

  -- scroll bar
  {
    "petertriho/nvim-scrollbar",
    config = function()
      require('scrollbar').setup()
    end
  },

  -- toggleterm
  {
    'akinsho/toggleterm.nvim',
    version = '*',
    -- config = true,
    config = function()
      require("toggleterm").setup({
        -- 1. 背景のシェーディング（暗転）を無効にする
        highlights = {
          Normal = {
            link = "Normal",
          },
          NormalFloat = {
            link = "NormalFloat",
          },
          FloatBorder = {
            link = "FloatBorder",
          },
        },
        shade_terminals = false,
      })
    end
  },

  -- tabset
  -- {
  --   "FotiadisM/tabset.nvim",
  --   config = function()
  --     require('tabset').setup({
  --       defaults = {
  --         tabwidth = 2,
  --         expandtab = true
  --       },
  --       languages = {
  --         go = {
  --           tabwidth = 4,
  --           expandtab = false
  --         }
  --       }
  --     })
  --   end
  -- },

  -- bufferline
  -- {
  --   'akinsho/bufferline.nvim',
  --   version = '*',
  --   dependencies = 'nvim-tree/nvim-web-devicons',
  --   config = function()
  --     vim.opt.termguicolors = true
  --     require("bufferline").setup {}
  --   end
  -- },

  -- close-buffers
  -- {
  --   'kazhala/close-buffers.nvim'
  -- },

  -- which-key
  {
    'folke/which-key.nvim',
    event = "VeryLazy",
    keys = {
      {
        "<leader>?",
        function()
          require('which-key').show({ global = false })
        end,
        desc = "Buffer Local Keymaps (which-key)"
      },
    },
  },

  --nvim-cursorline
  {
    'ya2s/nvim-cursorline',
    config = function()
      require('nvim-cursorline').setup({
        cursorline = {
          enable = true,
          timeout = 1000,
          number = false,
        },
        cursorword = {
          enable = true,
          min_length = 3,
          hl = { underline = true },
        }
      })
    end
  },

  -- no-neck-pain
  {
    "shortcuts/no-neck-pain.nvim",
    version = "*",
    config = function()
      require("no-neck-pain").setup({
        buffers = {
          right = {
            enabled = true,
          },
          scratchPad = {
            enabled = true,
            location = "~/notes",
          },
          bo = {
            filetype = "md",
          },
        },
        autocmds = {
          enableOnVimEnter = false,
          enableOnTabEnter = false,
          reloadOnColorSchemeChange = true,
        },
      })
      vim.keymap.set("n", "<space>zz", "<cmd>NoNeckPain<CR>")
    end,
  },

})
