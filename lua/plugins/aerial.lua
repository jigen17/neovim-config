return {
	"stevearc/aerial.nvim",
	event = "VeryLazy",
	opts = {
		backends = { "treesitter", "lsp", "markdown" },
		layout = {
			default_direction = "right",
			max_width = { 40, 0.3 },
			min_width = 30,
		},
		show_guides = true,
		filter_kind = false,
		keymaps = {
			["<CR>"] = "actions.jump",
			["o"] = "actions.jump",
			["<C-v>"] = "actions.jump_vsplit",
			["<C-s>"] = "actions.jump_split",
			["t"] = "actions.toggle_tree",
		},
	},
	keys = {
		{ "<leader>a", "<cmd>AerialToggle<CR>", desc = "Toggle code outline (aerial)" },
		{ "<leader>as", "<cmd>AerialNavToggle<CR>", desc = "Toggle aerial symbols" },
	},
}
