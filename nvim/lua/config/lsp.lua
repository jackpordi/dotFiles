-- Native LSP config (Neovim 0.11+). Server definitions come from nvim-lspconfig;
-- mason-lspconfig installs the servers and calls vim.lsp.enable() for them.
-- Overrides below are merged on top of nvim-lspconfig's defaults.

vim.lsp.config("*", {
  capabilities = require("blink.cmp").get_lsp_capabilities(),
})

-- Leave formatting to eslint
vim.lsp.config("ts_ls", {
  -- Use the git root (monorepo-friendly) instead of the nearest package.json
  root_dir = function(bufnr, on_dir)
    on_dir(vim.fs.root(bufnr, ".git") or vim.fs.root(bufnr, { "tsconfig.json", "package.json" }))
  end,
  on_attach = function(client)
    client.server_capabilities.documentFormattingProvider = false
    client.server_capabilities.documentRangeFormattingProvider = false
  end,
})

vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      workspace = { checkThirdParty = false, library = { vim.env.VIMRUNTIME } },
    },
  },
})

vim.lsp.config("ruff", {
  init_options = {
    settings = {
      organizeImports = true,
      codeAction = { disableRuleComment = { enable = false } },
    },
  },
})

-- gopls comes from Homebrew (not Mason), so enable it explicitly
vim.lsp.enable("gopls")

vim.diagnostic.config({
  severity_sort = true,
  float = { source = true },
  virtual_text = { spacing = 2, prefix = "●" },
})

-- Neovim 0.11+ ships default gr* LSP mappings (grn, grr, gra, ...). They make
-- our `gr` mapping wait for timeoutlen, so remove them.
for _, lhs in ipairs({ "grn", "grr", "gri", "grt", "grx" }) do
  pcall(vim.keymap.del, "n", lhs)
end
pcall(vim.keymap.del, { "n", "x" }, "gra")

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("user_lsp", { clear = true }),
  callback = function(args)
    local map = function(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = args.buf, silent = true, desc = desc })
    end
    local tb = require("telescope.builtin")

    -- Navigation (telescope)
    map("n", "gd", tb.lsp_definitions, "Go to definition")
    map("n", "gi", tb.lsp_implementations, "Go to implementation")
    map("n", "gt", tb.lsp_type_definitions, "Go to type definition")
    map("n", "<leader>D", vim.lsp.buf.type_definition, "Type definition")
    map("n", "<leader>s", tb.lsp_document_symbols, "Document symbols")
    map("n", "<leader>S", tb.lsp_dynamic_workspace_symbols, "Workspace symbols")

    -- Lspsaga UI
    map("n", "K", "<cmd>Lspsaga hover_doc<CR>", "Hover")
    map("n", "gr", "<cmd>Lspsaga finder<CR>", "References / finder")
    map("n", "<leader>rn", "<cmd>Lspsaga rename<CR>", "Rename")
    map("n", "<leader>do", "<cmd>Lspsaga code_action<CR>", "Code action")
    map("n", "<leader>e", "<cmd>Lspsaga show_line_diagnostics<CR>", "Line diagnostics")

    -- Signature help: insert-mode <C-s> is a Neovim default. (Normal-mode <C-k>
    -- used to be mapped here, which clobbered tmux-navigation "up".)

    map("n", "[d", function() vim.diagnostic.jump({ count = -1, float = true }) end, "Prev diagnostic")
    map("n", "]d", function() vim.diagnostic.jump({ count = 1, float = true }) end, "Next diagnostic")

    map("n", "<leader>fr", function() vim.lsp.buf.format({ async = true }) end, "Format")

    -- Workspace folders
    map("n", "<leader>wa", vim.lsp.buf.add_workspace_folder, "Add workspace folder")
    map("n", "<leader>wr", vim.lsp.buf.remove_workspace_folder, "Remove workspace folder")
    map("n", "<leader>wl", function() print(vim.inspect(vim.lsp.buf.list_workspace_folders())) end,
      "List workspace folders")
  end,
})
