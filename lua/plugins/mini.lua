-- mini.ai: smarter text objects (ia/da, if/df, ...) with cross-line support.
-- mini.pairs: type `(` and get `()` — auto-closes brackets/quotes/brackets.
vim.pack.add({ "https://github.com/echasnovski/mini.ai" })
vim.pack.add({ "https://github.com/echasnovski/mini.pairs" })

require("mini.ai").setup()
require("mini.pairs").setup()
