return {
	cmd = { "lua-language-server" },
	filetypes = { "lua" },
	root_markers = {
		".luarc.json",
		".luarc.jsonc",
		".luacheckrc",
		".stylua.toml",
		"selene.toml",
		"selene.yml",
		".git",
	},
	settings = {
		Lua = {
			library = { vim.env.VIMRUNTIME },
		},
		completion = {
			callSnippet = "Both",
			displayContext = 0,
		},
		hint = {
			enable = true,
		},
	},
}
