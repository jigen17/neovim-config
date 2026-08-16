return {
	"brenoprata10/nvim-highlight-colors",
	event = "BufReadPre",
	config = function()
		require("nvim-highlight-colors").setup({
			render = "background", -- "background" | "foreground" | "virtual"
			virtual_symbol = "■", -- symbol used when render = "virtual"
			virtual_symbol_prefix = " ",
			virtual_symbol_suffix = " ",
			virtual_symbol_position = "inline", -- "inline" | "eol" | "eow"

			enable_hex = true, -- #RRGGBB
			enable_short_hex = true, -- #RGB
			enable_rgb = true, -- rgb()
			enable_hsl = true, -- hsl()
			enable_var_usage = true, -- var(--my-color)
			enable_named_colors = true, -- "red", "blue" etc
			enable_tailwind = false, -- tailwind class colors

			-- custom colors/patterns if you need them
			custom_colors = {
				-- example:
				-- { label = "%-%-my%-var", color = "#ff0000" },
			},
		})
	end,
}
