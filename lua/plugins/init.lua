local dir = vim.fn.stdpath("config") .. "/lua/plugins"

-- Everything loads eagerly: the colorscheme must be set before the first
-- draw, which-key/gitsigns/treesitter need their autocmds registered before
-- the first buffer is read, and comment/flash/mini/persistence register
-- keymaps that must exist from the very first keypress (flash and
-- persistence defer their actual work to the keypress itself — see those
-- files).
--
-- An entry is either lua/plugins/<name>.lua, or a lua/plugins/<name>/
-- directory holding an init.lua (snacks).

-- vim.fs.dir order is OS-dependent; sort so load order (and the
-- icon-before-lualine dependency) is deterministic across machines.
local mods = {}
for name, kind in vim.fs.dir(dir) do
	local is_file = kind == "file" and name ~= "init.lua" and name:match("%.lua$") ~= nil
	local is_dir = kind == "directory" and vim.uv.fs_stat(dir .. "/" .. name .. "/init.lua") ~= nil
	if is_file then
		mods[#mods + 1] = vim.fn.fnamemodify(name, ":r")
	elseif is_dir then
		mods[#mods + 1] = name
	end
end
table.sort(mods)

for _, mod in ipairs(mods) do
	require("plugins." .. mod) -- goes through the vim.loader cache
end
