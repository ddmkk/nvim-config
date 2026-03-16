-- telescope-file-browser
local status, telescope = pcall(require, "telescope")
local actions = require('telescope.actions')
local builtin = require('telescope.builtin')
local function telescope_buffer_dir()
  return vim.fn.expand('%:p:h')
end
local fb_actions = require "telescope".extensions.file_browser.actions

telescope.setup {
  defaults = {
    mappings = {
      n = {
        ["q"] = actions.close,
        -- バッファを閉じる
        ["<C-d>"] = require('telescope.actions').delete_buffer
      },
      i = {
        -- バッファを閉じる
        ["<C-d>"] = require('telescope.actions').delete_buffer
      }
    }
  },
  extensions = {
    file_browser = {
      theme = "dropdown",
      -- disables netrw and use telescope-file-browser in its place
      hijack_netrw = true,
      mappings = {
        ["i"] = {
          -- your custom insert mode mappings
        },
        ["n"] = {
          -- your custom normal mode mappings
          ["N"] = fb_actions.create,
          ["h"] = fb_actions.goto_parent_dir,
          ["l"] = fb_actions.open, -- @XXX wslの場合はLinuxにxdg-utilsのインストールが必要
          ["/"] = function()
            vim.cmd('startinsert')
          end
        },
      },
    },
  },
}

telescope.load_extension("file_browser")
-- feでファイラー起動
vim.keymap.set("n", "<space>fe", function()
  telescope.extensions.file_browser.file_browser({
    path = "%:p:h",
    cwd = telescope_buffer_dir(),
    respect_gitignore = false,
    hidden = true,
    grouped = true,
    preview = false,
    initial_mode = "normal",
    layout_config = { height = 30 }
  })
end)
-- fbでバッファ起動
-- vim.keymap.set("n", "<Leader>fb", builtin.buffers, {})






vim.keymap.set("n", "<leader>fp", "<cmd>Telescope find_files<CR>")
vim.keymap.set("n", "<leader>fg", "<cmd>Telescope live_grep<CR>")
vim.keymap.set("n", "<leader>fb", "<cmd>Telescope buffers<CR>")
vim.keymap.set("n", "<leader>fl", "<cmd>Telescope lsp_references<CR>")
