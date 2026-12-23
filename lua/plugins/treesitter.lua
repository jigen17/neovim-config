-- Tree-sitter parsers + queries.
--
-- NOTE: nvim-treesitter's current branch (the only one supporting Neovim 0.12)
-- explicitly does not support lazy-loading, so this stays eager. Parser
-- compilation needs `gcc` and `tree-sitter` on PATH (both installed via scoop).
-- rebuild parsers when the plugin updates (must be registered before pack.add)
vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    if ev.data.spec.name == "nvim-treesitter" and ev.data.kind == "update" then
      if not ev.data.active then
        vim.cmd.packadd("nvim-treesitter")
      end
      vim.cmd("TSUpdate")
    end
  end,
})

vim.pack.add({ "https://github.com/nvim-treesitter/nvim-treesitter" })

require("nvim-treesitter").setup({
	install_dir = vim.fn.stdpath("data") .. "/site",
})

local parsers = {
	-- shipped with the runtime, but install them properly anyway
	"lua",
	"vim",
	"vimdoc",
	"query",
	-- languages you actually open
	"c",
	"cpp",
	"rust",
	"typescript",
	"javascript",
	"tsx",
	"json",
	"markdown",
	"markdown_inline",
	"bash",
	"html",
	"css",
	"python",
	"toml",
	"yaml",
	"diff",
	"regex",
	"gitcommit",
	"git_rebase",
	"http",
}

-- `tree-sitter build` picks MSVC's cl.exe when it can find VS Build Tools
-- (installed here, but vcvars never runs, so cl always fails). Point it at gcc
-- explicitly — mingw is on PATH via scoop.
if vim.fn.has("win32") == 1 and vim.fn.executable("gcc") == 1 then
	vim.env.CC = "gcc"
end

-- Async, and a no-op for parsers that are already installed (~7ms check).
-- This is what makes `foldexpr = v:lua.vim.treesitter.foldexpr()` in
-- core/options.lua work. Parsers are already compiled, and highlight/fold go
-- through the eager FileType autocmds below, which load parsers on demand.
require("nvim-treesitter").install(parsers)

-- Highlight any buffer whose filetype has a parser available. `pcall` because
-- a missing parser must not break the buffer.
vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("treesitter-highlight", { clear = true }),
	callback = function(args)
		pcall(vim.treesitter.start, args.buf)
	end,
})
