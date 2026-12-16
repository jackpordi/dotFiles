local opt = vim.opt

-- Line numbers
opt.number = true
opt.relativenumber = true

-- UI
opt.termguicolors = true
opt.cursorline = true
opt.colorcolumn = "80"
opt.signcolumn = "yes"
opt.winborder = "rounded" -- borders on hover/signature/diagnostic floats

-- System clipboard + mouse
opt.clipboard = "unnamedplus"
opt.mouse = "a"

-- Indentation
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.smartindent = true

-- Search
opt.hlsearch = true
opt.incsearch = true
opt.ignorecase = true
opt.smartcase = true

-- Splits open right / below
opt.splitbelow = true
opt.splitright = true

-- Timing
opt.ttimeoutlen = 20
opt.timeoutlen = 1000
opt.updatetime = 250

-- Files
opt.swapfile = false
opt.autoread = true
opt.undofile = true

opt.completeopt = "menuone,noselect"

-- Folding (treesitter-based, everything open by default)
opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldlevel = 99

vim.g.rust_recommended_style = false
