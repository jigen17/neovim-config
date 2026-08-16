return {
	-- Kanagawa
	"rebelot/kanagawa.nvim",
	-- Gruvbox
	"ellisonleao/gruvbox.nvim",
	-- Solarized Osaka
	"craftzdog/solarized-osaka.nvim",
	"EdenEast/nightfox.nvim",
	"loctvl842/monokai-pro.nvim",
	--#chocolate colorscheme
	{
		"qaptoR-nvim/chocolatier.nvim",
		priority = 1000,
		config = function()
			vim.cmd.colorscheme("chocolatier")
		end,
	},
}
