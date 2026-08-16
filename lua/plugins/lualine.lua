return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	lazy = false,

	config = function()
		local colors = {
			fg = "#EFE1DD",
			bg = "none",
			color0 = "#474A4B",
			color1 = "#6D3826",
			color2 = "#9C4D2F",
			color3 = "#976B5D",
			color6 = "#748589",
			color5 = "#B98579",
			color4 = "#D2A89E",
			color7 = "#E0CBC6",
			color8 = "#9D8E8B",
		}

		require("lualine").setup({
			options = {
				theme = "auto",
				component_separators = "",
				section_separators = { left = "", right = "" },
			},
			sections = {
				lualine_a = {
					{
						"mode",
						icons_enabled = true,
						icon = " ",
					},
				},
				lualine_b = {
					-- Git info goes here instead of filename
					{
						"branch",
						icon = "",
						separator = { right = "" },
					},
					{
						"diff",
						colored = true,
						symbols = { added = "+", modified = "~", removed = "-" },
					},
				},
				lualine_c = {
					"%=",
					{
						"filetype",
						separator = { left = "" },
						color = { bg = none },
					},
					{
						"lsp_status",
						icon = " ",
						separator = { right = "" },
					},
					{
						"diagnostics",
						separator = { right = "" },
					},
				},
				lualine_x = {
					-- Whatever you want here
					{ "encoding", separator = { left = "" } },
				},
				lualine_y = { "progress" },
				lualine_z = {
					{ "location", separator = { right = "▊" } },
				},
			},
			winbar = {
				lualine_a = {
					{
						"filename",
						path = 1,
					},
				},
				lualine_b = {},
				lualine_c = {},
				lualine_x = {},
				lualine_y = {},
				lualine_z = {},
			},
			inactive_winbar = {
				lualine_a = {
					{ "filename", path = 1 },
				},
				lualine_b = {},
				lualine_c = {},
				lualine_x = {},
				lualine_y = {},
				lualine_z = {},
			},
		})
	end,
}
