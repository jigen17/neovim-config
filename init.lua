require("core.options")

-- On a remote Neovim server (started headless by remote-nvim) there is no UI to
-- answer the "These plugins will be installed" prompt, so auto-confirm there.
-- Locally we keep the prompt.
if vim.fn.has("win32") == 0 and vim.pack ~= nil then
	local pack_add = vim.pack.add
	vim.pack.add = function(specs, opts)
		opts = opts or {}
		if opts.confirm == nil then
			opts.confirm = false
		end
		return pack_add(specs, opts)
	end
end

-- Plugins must be loaded before core.lsp: `vim.pack.add()` puts plugins such as
-- mason.nvim on the runtimepath, and core.lsp requires them.
require("plugins")

require("core.autocmds")
require("core.keymaps")
require("core.lsp")
