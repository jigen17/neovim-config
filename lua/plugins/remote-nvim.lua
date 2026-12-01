-- Remote development over SSH: local UI, Neovim + LSP running on the server.
-- Docs: https://github.com/amitds1997/remote-nvim.nvim
vim.pack.add({
	"https://github.com/nvim-lua/plenary.nvim",
	"https://github.com/MunifTanjim/nui.nvim",
	"https://github.com/amitds1997/remote-nvim.nvim",
})

require("remote-nvim").setup({})

local map = vim.keymap.set
map("n", "<leader>rs", "<cmd>RemoteStart<cr>", { desc = "Remote: start SSH session" })
map("n", "<leader>rd", "<cmd>RemoteStart duotech<cr>", { desc = "Remote: DuoTech server" })
map("n", "<leader>rl", "<cmd>RemoteLog<cr>", { desc = "Remote: view log" })
