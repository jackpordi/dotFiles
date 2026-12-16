return {
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = {
      { "<leader>nt", function() require("nvim-tree.api").tree.toggle({ find_file = false, focus = true }) end,
        desc = "Toggle file tree" },
      { "<leader>ff", function() require("nvim-tree.api").tree.toggle({ find_file = true, focus = true }) end,
        desc = "Reveal file in tree" },
    },
    init = function()
      -- Disable netrw so nvim-tree can handle `nvim <dir>`
      vim.g.loaded_netrw = 1
      vim.g.loaded_netrwPlugin = 1
    end,
    opts = {
      view = { side = "right", width = 60 },
    },
  },
}
