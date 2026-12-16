return {
  {
    "nvim-telescope/telescope.nvim",
    version = "*",
    cmd = "Telescope",
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    keys = {
      {
        "<C-p>",
        function()
          require("telescope.builtin").find_files({
            find_command = { "rg", "--follow", "--files", "--hidden", "--glob", "!.git" },
          })
        end,
        desc = "Find files",
      },
      { "<leader>b", function() require("telescope.builtin").buffers() end, desc = "Buffers" },
      { "<leader>fw", function() require("telescope.builtin").live_grep() end, desc = "Live grep" },
      { "<leader>gt", function() require("telescope.builtin").git_status() end, desc = "Git status" },
      { "<leader>tr", function() require("telescope.builtin").treesitter() end, desc = "Treesitter symbols" },
      { "<leader>fh", function() require("telescope.builtin").help_tags() end, desc = "Help tags" },
      { "<leader>fo", function() require("telescope.builtin").oldfiles() end, desc = "Recent files" },
      { "<leader>th", function() require("telescope.builtin").colorscheme() end, desc = "Colorschemes" },
    },
    config = function()
      local telescope = require("telescope")
      telescope.setup({
        defaults = { file_ignore_patterns = { "node_modules" } },
      })
      telescope.load_extension("fzf")
    end,
  },
}
