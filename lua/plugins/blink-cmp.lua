return {
	"saghen/blink.cmp",
	dependencies = {
		"saghen/blink.lib",
		"rafamadriz/friendly-snippets",
		"onsails/lspkind.nvim",
		"brenoprata10/nvim-highlight-colors",
	},
	version = false,
	---@module 'blink.cmp'
	---@type blink.cmp.Config
	config = function()
		require("nvim-highlight-colors").setup({
			render = "background",
			virtual_symbol = "■",
			virtual_symbol_prefix = " ",
			virtual_symbol_suffix = " ",
			virtual_symbol_position = "inline",
			enable_hex = true,
			enable_short_hex = true,
			enable_rgb = true,
			enable_hsl = true,
			enable_var_usage = true,
			enable_named_colors = true,
			enable_tailwind = false,
			custom_colors = {},
		})

		local lspkind = require("lspkind")

		require("blink.cmp").setup({
			keymap = {
				preset = "default",
				["<C-y>"] = { "accept", "fallback" },
				["<C-e>"] = { "hide", "fallback" },
				["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
				["<C-n>"] = { "select_next", "fallback" },
				["<C-p>"] = { "select_prev", "fallback" },
				["<Down>"] = { "select_next", "fallback" },
				["<Up>"] = { "select_prev", "fallback" },
				["<C-k>"] = { "show_signature", "hide_signature", "fallback" },
			},
			cmdline = {
				keymap = { preset = "default" },
				completion = {
					ghost_text = { enabled = true },
				},
			},
			appearance = {
				nerd_font_variant = "mono",
			},
			completion = {
				documentation = {
					auto_show = true,
					window = { border = "rounded", winblend = 40 },
				},
				menu = {
					border = "rounded",
					winblend = 40,
					draw = {
						treesitter = { "lsp" },
						columns = {
							{ "label", "label_description", gap = 1 },
							{ "kind_icon", "kind" },
						},
						-- ── highlight-colors integration ──
						components = {
							kind_icon = {
								ellipsis = false,
								text = function(ctx)
									local color_item = require("nvim-highlight-colors").format(
										ctx.item.documentation,
										{ kind = ctx.kind }
									)
									local icon, _, _ = lspkind.symbolic(ctx.kind, { mode = "symbol" })
									-- if it's a color, swap the icon for a color swatch
									return color_item and color_item.abbr or icon
								end,
								highlight = function(ctx)
									local color_item = require("nvim-highlight-colors").format(
										ctx.item.documentation,
										{ kind = ctx.kind }
									)
									-- if it's a color use its highlight, otherwise lspkind's
									return color_item and color_item.abbr_hl_group or lspkind.get_symbol_hl(ctx.kind)
								end,
							},
						},
					},
				},
			},
			signature = {
				enabled = true,
				window = { border = "rounded", winblend = 40 },
			},
			sources = {
				default = { "lsp", "path", "snippets", "buffer" },
			},
			fuzzy = { implementation = "prefer_rust" },
		})
	end,
}
