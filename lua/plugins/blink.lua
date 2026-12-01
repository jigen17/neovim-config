vim.pack.add({
	-- Pin to a release tag: blink infers its prebuilt fuzzy binary version from
	-- `git describe --tags`, which fails when tracking a plain branch.
	{ src = "https://github.com/Saghen/blink.cmp", version = "v1.10.2" },
	"https://github.com/rafamadriz/friendly-snippets",
})

-- LSP completions are the primary source; blink expands LSP snippet items
-- (InsertTextFormat.Snippet) natively via vim.snippet, so `lsp` first means
-- you get the server's snippets, then path/buffer as fallback.
require("blink.cmp").setup({
	keymap = { preset = "default" },
	appearance = { nerd_font_variant = "mono" },
	completion = {
		documentation = { auto_show = true, auto_show_delay_ms = 200 },
		ghost_text = { enabled = true },
		menu = { draw = { treesitter = { "lsp" } } },
	},
	sources = {
		default = { "lsp", "path", "snippets", "buffer" },
		providers = {
			lsp = { score_offset = 100 },
		},
	},
	-- Downloads a prebuilt frizbee binary on Windows; falls back to the Lua
	-- matcher (with a warning) when the download is unavailable.
	fuzzy = { implementation = "prefer_rust_with_warning" },
	signature = { enabled = true },
})
