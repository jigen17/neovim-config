vim.pack.add({
	{ src = "https://github.com/saecki/crates.nvim", version = "v0.7.1" },
})

-- Cargo.toml brain.
-- * crate names: searched live on crates.io (completion.crates, off by default)
-- * versions + features: served by an in-process language server, which the
--   `lsp` entry of blink.cmp's sources picks up automatically
-- Bonus: `K` hover, `<leader>la` code actions and diagnostics work in
-- Cargo.toml through your normal LspAttach maps, since it's a real client.
require("crates").setup({
	lsp = {
		enabled = true,
		actions = true,
		completion = true,
		hover = true,
	},
	completion = {
		crates = {
			enabled = true, -- crate NAME search on crates.io
			min_chars = 2, -- "se" should already suggest serde
			max_results = 8,
		},
	},
})
