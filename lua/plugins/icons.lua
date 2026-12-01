-- Filetype/devicon glyphs. Used by lualine, snacks (picker/explorer/dashboard)
-- and anything else that asks for file icons.
vim.pack.add({ "https://github.com/nvim-tree/nvim-web-devicons" })

require("nvim-web-devicons").setup({
	-- `default = true` registers it as the fallback icon provider, which is what
	-- snacks/lualine fall back to when mini.icons isn't installed.
	default = true,
	strict = false,
})
