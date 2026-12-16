-- Note: commenting (gc / gcc) is built into Neovim now, so Comment.nvim and
-- nvim-ts-context-commentstring are gone.
return {
  {
    "https://codeberg.org/andyg/leap.nvim", -- moved from github.com/ggandor
    config = function()
      vim.keymap.set({ "n", "x", "o" }, "s", "<Plug>(leap-forward)")
      vim.keymap.set({ "n", "x", "o" }, "S", "<Plug>(leap-backward)")
      vim.keymap.set("n", "gs", "<Plug>(leap-from-window)")
    end,
  },

  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {},
  },

  {
    "kylechui/nvim-surround",
    event = "VeryLazy",
    opts = {},
  },

  {
    "nvim-mini/mini.ai", -- moved from echasnovski/mini.ai
    event = "VeryLazy",
    opts = {},
  },

  "tpope/vim-fugitive",

  "farmergreg/vim-lastplace",

  {
    "alexghergh/nvim-tmux-navigation",
    opts = {
      disable_when_zoomed = true,
      keybindings = {
        left = "<C-h>",
        down = "<C-j>",
        up = "<C-k>",
        right = "<C-l>",
        next = "<C-Space>",
      },
    },
  },
}
