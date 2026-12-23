-- lua/core/options.lua
local opt = vim.opt
local g = vim.g

--Global
g.mapleader = " "
g.maplocalleader = " "

-- Mason's shims must be on PATH before any LSP client spawns — that happens
-- while startup files are still being read. mason.setup() also prepends this,
-- but it is deferred to VimEnter now (see core/lsp.lua), so do it here.
local mason_bin = vim.fn.stdpath("data") .. "/mason/bin"
if vim.uv.fs_stat(mason_bin) and not (vim.env.PATH or ""):find(mason_bin, 1, true) then
	vim.env.PATH = mason_bin .. (vim.fn.has("win32") == 1 and ";" or ":") .. (vim.env.PATH or "")
end

-- UI
opt.termguicolors = true
opt.number = true
opt.relativenumber = true
opt.signcolumn = "yes"
opt.cursorline = true
opt.wrap = false
opt.list = true
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Indentation
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = 2
opt.autoindent = true
opt.smartindent = true

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

-- Behavior
opt.mouse = "a"
opt.undofile = true
opt.undodir = vim.fn.stdpath("data") .. "/undo"
opt.swapfile = false
opt.backup = false
opt.clipboard = "unnamedplus" -- yank/delete/change also reach the system clipboard

-- Performance
opt.updatetime = 250
opt.timeoutlen = 300

-- Splits
opt.splitbelow = true
opt.splitright = true

-- Folding
opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldtext = ""
opt.foldlevel = 99
opt.foldlevelstart = 99
opt.foldnestmax = 4


opt.laststatus = 3
opt.showmode = false
opt.confirm = true -- ask before discarding changes
opt.modeline = false -- files can't set editor options
opt.exrc = false -- no project-local config
opt.winborder = "rounded"
opt.completeopt = { "menuone", "noselect", "popup" }

-- unused remote plugin providers
for _, p in ipairs({ "node", "perl", "python3", "ruby" }) do
  g["loaded_" .. p .. "_provider"] = 0
end
