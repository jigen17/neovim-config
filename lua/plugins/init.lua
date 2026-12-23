local dir = vim.fn.stdpath("config") .. "/lua/plugins"

-- Everything loads eagerly: the colorscheme must be set before the first
-- draw, which-key/gitsigns/treesitter need their autocmds registered before
-- the first buffer is read, and comment/flash/mini/persistence register
-- keymaps that must exist from the very first keypress (flash and
-- persistence defer their actual work to the keypress itself — see those
-- files).

-- vim.fs.dir order is OS-dependent; sort so load order (and the
-- icon-before-lualine dependency) is deterministic across machines.
local files = {}
for name, kind in vim.fs.dir(dir) do
	if kind == "file" and name ~= "init.lua" and name:match("%.lua$") then
		files[#files + 1] = vim.fn.fnamemodify(name, ":r")
	end
end
table.sort(files)

for _, mod in ipairs(files) do
	dofile(dir .. "/" .. mod .. ".lua")
end
