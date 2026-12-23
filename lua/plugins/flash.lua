-- Flash: label-assisted motion. s = jump anywhere, S = treesitter-aware jump.
-- (The README also suggests <C-s> as a search toggle; skipped on purpose —
-- core/keymaps.lua uses <C-s> for :write.)
--
-- pack.add + setup run on the first keypress: this file only registers the
-- keymaps, so startup never pays flash's ~69ms.
local loaded = false
local function load()
	if loaded then
		return
	end
	loaded = true
	vim.pack.add({ "https://github.com/folke/flash.nvim" })
	require("flash").setup()
end

local map = vim.keymap.set
map({ "n", "x", "o" }, "s", function()
	load()
	require("flash").jump()
end, { desc = "Flash jump" })
map({ "n", "x", "o" }, "S", function()
	load()
	require("flash").treesitter()
end, { desc = "Flash treesitter jump" })
