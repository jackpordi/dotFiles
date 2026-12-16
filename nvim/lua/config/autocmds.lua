local group = vim.api.nvim_create_augroup("user_config", { clear = true })
local autocmd = vim.api.nvim_create_autocmd

-- Underlined cursorline, hidden in terminal buffers
autocmd("ColorScheme", {
  group = group,
  callback = function()
    vim.api.nvim_set_hl(0, "CursorLine", { underline = true })
  end,
})
autocmd({ "WinEnter", "BufEnter" }, {
  group = group,
  callback = function()
    vim.wo.cursorline = vim.bo.filetype ~= "toggleterm" and vim.bo.buftype ~= "terminal"
  end,
})

-- Terminal buffers: no numbers, start in insert mode
autocmd("TermOpen", {
  group = group,
  callback = function()
    vim.wo.number = false
    vim.wo.relativenumber = false
    vim.cmd.startinsert()
  end,
})

-- Line numbers in help
autocmd("FileType", {
  group = group,
  pattern = "help",
  callback = function() vim.wo.number = true end,
})

-- Spellcheck MDX
autocmd({ "BufNewFile", "BufRead" }, {
  group = group,
  pattern = "*.mdx",
  callback = function()
    vim.wo.spell = true
    vim.opt_local.spellsuggest = "best,9"
  end,
})

-- `nvim .` opens nvim-tree instead of netrw
autocmd("VimEnter", {
  group = group,
  callback = function(data)
    if vim.fn.isdirectory(data.file) == 1 then
      vim.cmd.cd(data.file)
      require("nvim-tree.api").tree.open()
    end
  end,
})

-- Replaces project.nvim: cd to the project root (.git / package.json) of the current file
autocmd("BufEnter", {
  group = group,
  callback = function(args)
    if vim.bo[args.buf].buftype ~= "" then return end
    local root = vim.fs.root(args.buf, { ".git", "package.json" })
    if root and root ~= vim.fn.getcwd() then
      vim.fn.chdir(root)
    end
  end,
})

-- Brief highlight on yank
autocmd("TextYankPost", {
  group = group,
  callback = function() vim.hl.on_yank() end,
})
