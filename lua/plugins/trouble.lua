-- Trouble: diagnostics/symbols/quickfix in a sidebar.
-- Lives under <leader>c ("code problems"): <leader>x is the no-yank delete in
-- core/keymaps.lua, and sharing the prefix would add a timeoutlen delay to
-- every <leader>x press.
vim.pack.add({ "https://github.com/folke/trouble.nvim" })

require("trouble").setup()

local map = vim.keymap.set
map("n", "<leader>cd", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", { desc = "Document diagnostics (Trouble)" })
map("n", "<leader>cw", "<cmd>Trouble diagnostics toggle<cr>", { desc = "Workspace diagnostics (Trouble)" })
map("n", "<leader>cs", "<cmd>Trouble symbols toggle<cr>", { desc = "Document symbols (Trouble)" })
map("n", "<leader>cq", "<cmd>Trouble qflist toggle<cr>", { desc = "Quickfix list (Trouble)" })
map("n", "<leader>cl", "<cmd>Trouble loclist toggle<cr>", { desc = "Location list (Trouble)" })
