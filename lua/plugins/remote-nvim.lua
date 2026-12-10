-- Remote development over SSH: local UI, Neovim + LSP running on the server.
-- Docs: https://github.com/amitds1997/remote-nvim.nvim
--
-- Usage:
--   <leader>rs  -> :RemoteStart (host picker)
--   :RemoteStart duotech  -> after the first successful connection saves it
--   <leader>rl  -> :RemoteLog
local home = vim.fn.expand("~"):gsub("\\", "/")

-- remote-nvim expands SSH config paths with `sh -c "echo ..."`. On Windows,
-- Git's sh must be on PATH; otherwise parsing fails. Git Bash also rewrites
-- "~" to /c/... which Windows cannot resolve, hence the absolute paths below.
local git_sh_dir = "C:/Program Files/Git/usr/bin"
if vim.fn.isdirectory(git_sh_dir) == 1 and not (vim.env.PATH or ""):find(git_sh_dir, 1, true) then
	vim.env.PATH = git_sh_dir .. ";" .. (vim.env.PATH or "")
end

vim.pack.add({
	"https://github.com/nvim-lua/plenary.nvim",
	"https://github.com/nvim-telescope/telescope.nvim",
	"https://github.com/MunifTanjim/nui.nvim",
	"https://github.com/amitds1997/remote-nvim.nvim",
})

require("remote-nvim").setup({
	ssh_config = {
		ssh_config_file_paths = { home .. "/.ssh/config" },
	},
})

require("telescope").setup({})
require("telescope").load_extension("remote-nvim")

local map = vim.keymap.set
map("n", "<leader>rs", "<cmd>RemoteStart<cr>", { desc = "Remote: connect (picker)" })
map("n", "<leader>rl", "<cmd>RemoteLog<cr>", { desc = "Remote: view log" })
map("n", "<leader>ri", "<cmd>RemoteInfo<cr>", { desc = "Remote: session info" })
