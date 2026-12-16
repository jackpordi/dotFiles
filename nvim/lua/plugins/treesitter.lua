-- nvim-treesitter `main` branch (the rewrite). Highlighting/folds/indent are now
-- enabled per-buffer via a FileType autocmd instead of `configs.setup{}`.
-- Requires the `tree-sitter` CLI (brew install tree-sitter-cli).

local ensure_installed = {
  "bash", "css", "diff", "dockerfile", "gitcommit", "go", "html", "javascript",
  "jsdoc", "json", "lua", "luadoc", "markdown", "markdown_inline", "prisma",
  "python", "query", "regex", "rust", "sql", "toml", "tsx", "typescript",
  "vim", "vimdoc", "yaml",
}

return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      local ts = require("nvim-treesitter")
      ts.install(ensure_installed)

      -- MDX: highlight as markdown
      vim.filetype.add({ extension = { mdx = "mdx" } })
      vim.treesitter.language.register("markdown", "mdx")

      local available = {}
      for _, lang in ipairs(ts.get_available()) do available[lang] = true end

      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("user_treesitter", { clear = true }),
        callback = function(args)
          local lang = vim.treesitter.language.get_lang(args.match)
          if not lang then return end

          local function enable()
            if not vim.api.nvim_buf_is_valid(args.buf) then return end
            if pcall(vim.treesitter.start, args.buf, lang) then
              vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
            end
          end

          if vim.treesitter.language.add(lang) then
            enable()
          elseif available[lang] then
            -- Like the old `ensure_installed = "all"`, but on demand
            ts.install(lang):await(function() vim.schedule(enable) end)
          end
        end,
      })
    end,
  },

  {
    "windwp/nvim-ts-autotag",
    event = { "BufReadPre", "BufNewFile" },
    opts = {},
  },

  {
    "Wansmer/treesj",
    keys = {
      { "gJ", "<cmd>TSJJoin<CR>", desc = "Join block" },
      { "gS", "<cmd>TSJSplit<CR>", desc = "Split block" },
    },
    opts = { use_default_keymaps = false },
  },

  {
    "danymat/neogen",
    keys = {
      { "<leader>nf", function() require("neogen").generate() end, desc = "Generate annotation" },
    },
    opts = {},
  },

  {
    "stevearc/aerial.nvim",
    keys = { { "<leader>a", "<cmd>AerialToggle<CR>", desc = "Symbol outline" } },
    opts = {
      layout = {
        max_width = { 100, 0.8 },
        min_width = 0.5,
        default_direction = "float",
      },
      highlight_on_hover = true,
      close_on_select = true,
      float = {
        relative = "editor",
        max_height = 0.9,
        min_height = { 32, 0.4 },
      },
    },
  },
}
