local function float_term(cmd)
  local term
  return function()
    term = term or require("toggleterm.terminal").Terminal:new({
      cmd = cmd,
      hidden = true,
      direction = "float",
      persist_mode = true,
    })
    term:toggle()
  end
end

return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    keys = {
      { "<C-|>", desc = "Toggle terminal" },
      { "<leader>z", float_term("lazygit"), desc = "Lazygit" },
      { "<leader>ht", float_term("htop"), desc = "htop" },
    },
    opts = {
      size = function(term)
        if term.direction == "horizontal" then
          return 15
        elseif term.direction == "vertical" then
          return math.floor(vim.o.columns * 0.4)
        end
      end,
      open_mapping = [[<C-|>]],
      hide_numbers = true,
      shade_terminals = true,
      shading_factor = 1,
      start_in_insert = true,
      insert_mappings = true,
      persist_size = true,
      direction = "vertical",
      close_on_exit = true,
      float_opts = {
        winblend = 3,
        highlights = { border = "Normal", background = "Normal" },
      },
    },
    config = function(_, opts)
      require("toggleterm").setup(opts)

      -- <C-hjkl> moves out of terminal windows
      vim.api.nvim_create_autocmd("TermOpen", {
        pattern = "term://*",
        callback = function(args)
          for _, dir in ipairs({ "h", "j", "k", "l" }) do
            vim.keymap.set("t", "<C-" .. dir .. ">", [[<C-\><C-n><C-w>]] .. dir, { buffer = args.buf })
          end
        end,
      })
      vim.api.nvim_create_autocmd("BufEnter", { pattern = "term://*", command = "startinsert" })
    end,
  },
}
