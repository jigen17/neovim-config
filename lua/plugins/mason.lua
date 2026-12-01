-- LSP server installer. mason-lspconfig also needs nvim-lspconfig available.
vim.pack.add({
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/mason-org/mason-lspconfig.nvim",
	{ src = "https://github.com/neovim/nvim-lspconfig", name = "nvim-lspconfig" },
})
