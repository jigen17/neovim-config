return {
	cmd = { "rust-analyzer" },
	filetypes = { "rust" },
	root_markers = { "Cargo.toml", "rust-project.json" },
	settings = {
		["rust-analyzer"] = {
			checkOnSave = { command = "clippy" },
			procMacro = { enable = true },
			lens = { enabled = true, debug = { enable = true } },
			inlayHints = {
				bindingModeHints = { enable = true },
				chainingHints = { enable = true },
				closureCaptureHints = { enable = true },
				closingBraceHints = { enable = true, minLines = 30 },
				closureReturnTypeHints = { enable = true },
				parameterHints = { enable = true },
				typeHints = { enable = true },
				implicitDrops = { enable = true },
			},
			cargo = { features = "all" },
		},
	},
}
