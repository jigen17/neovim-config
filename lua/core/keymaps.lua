local map = vim.keymap.set
local opts = { noremap = true, silent = true }

map("n", "<Esc>", "<cmd>nohlsearch<CR>", opts)

map("n", "<C-s>", "<cmd>write<CR>", { noremap = true, silent = true, desc = "Save file" })
map("i", "<C-s>", "<cmd>write<CR><Esc>", { noremap = true, silent = true, desc = "Save file" })

map("n", "<C-h>", "<C-w>h", opts)
map("n", "<C-j>", "<C-w>j", opts)
map("n", "<C-k>", "<C-w>k", opts)
map("n", "<C-l>", "<C-w>l", opts)

map("n", "<C-Up>", "<cmd>resize +2<CR>", opts)
map("n", "<C-Down>", "<cmd>resize -2<CR>", opts)
map("n", "<C-Left>", "<cmd>vertical resize -2<CR>", opts)
map("n", "<C-Right>", "<cmd>vertical resize +2<CR>", opts)

map("v", "<", "<gv", opts)
map("v", ">", ">gv", opts)

map("n", "<A-j>", "<cmd>m .+1<CR>==", { desc = "Move down" })
map("n", "<A-k>", "<cmd>m .-2<CR>==", { desc = "Move up" })
map("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move down" })
map("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move up" })

map("n", "<leader>d", "<cmd>t .<CR>", { desc = "Duplicate line" })
map("v", "<leader>d", ":t '>+1<CR>", { desc = "Duplicate selection" })

map("n", "<leader>x", '"_dd', { desc = "Delete line (no yank)" })
map("v", "<leader>x", '"_d', { desc = "Delete (no yank)" })

--window spliting
map("n", "<leader>wv", ':vsplit', { desc = "Split the  window vertically" })
map("n", "<leader>wh", ':split', { desc = "Split the  window  horizontally" })
map("n", "<leader>wd", ':close', { desc = "Delete the current  window" })
map("n", "<leader>wnh", ':new', { desc = "Create  new epty window  horizontally" })
map("n", "<leader>wnv", ':vnew', { desc = "Create new  empty  window  vertically" })



local inlay_hint_toggle = function()
	local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = 0 })
	vim.lsp.inlay_hint.enable(not enabled, { bufnr = 0 })
end
local toggle_dark = function()
	vim.o.background = vim.o.background == "dark" and "light" or "dark"
end
map("n", "<leader>i", inlay_hint_toggle, { desc = "Toggle inlay Hints" })
map("n", "<leader>tb", toggle_dark, { desc = " Toggle background color " })
