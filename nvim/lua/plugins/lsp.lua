return {
  -- Server definitions (consumed by vim.lsp.config / vim.lsp.enable)
  "neovim/nvim-lspconfig",

  -- Installs servers and auto-enables them. Server overrides live in config/lsp.lua.
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      { "mason-org/mason.nvim", opts = {} },
      "neovim/nvim-lspconfig",
    },
    opts = {
      ensure_installed = {
        "ts_ls",
        "eslint",
        "prismals",
        "lua_ls",
        "rust_analyzer",
        "pyright",
        "ruff",
      },
    },
  },

  {
    "nvimdev/lspsaga.nvim",
    event = "LspAttach",
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    opts = {
      lightbulb = { enable = false },
      symbol_in_winbar = { enable = false },
    },
  },

  -- Completion: replaces nvim-cmp + LuaSnip + lspkind + cmp-* sources
  {
    "saghen/blink.cmp",
    version = "1.*", -- release tags ship a prebuilt fuzzy-matcher binary
    dependencies = { "rafamadriz/friendly-snippets" },
    event = { "InsertEnter", "CmdlineEnter" },
    opts = {
      keymap = {
        preset = "enter", -- <CR> accepts, <C-space> opens, <C-e> closes
        ["<C-d>"] = { "scroll_documentation_up", "fallback" },
        ["<C-f>"] = { "scroll_documentation_down", "fallback" },
        ["<C-j>"] = { "snippet_forward", "fallback" },
        ["<C-k>"] = { "snippet_backward", "fallback" },
      },
      completion = {
        documentation = { auto_show = true, auto_show_delay_ms = 200 },
        accept = { auto_brackets = { enabled = true } },
      },
      signature = { enabled = true },
      sources = {
        default = { "lsp", "path", "snippets", "buffer" },
      },
    },
  },
}
