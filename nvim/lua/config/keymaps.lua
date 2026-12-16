local map = vim.keymap.set

-- Buffer navigation
map("n", "L", "<cmd>bnext<CR>", { desc = "Next buffer" })
map("n", "H", "<cmd>bprev<CR>", { desc = "Previous buffer" })

-- Terminal helpers (used to live in toggleterm.lua)
vim.api.nvim_create_user_command("Vterm", "vsplit | term", {})
vim.api.nvim_create_user_command("Sterm", "split | term", {})
