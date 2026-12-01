require("core.options")

-- Plugins must be loaded before core.lsp: `vim.pack.add()` puts plugins such as
-- mason.nvim on the runtimepath, and core.lsp requires them.
require("plugins")

require("core.autocmds")
require("core.keymaps")
require("core.lsp")
