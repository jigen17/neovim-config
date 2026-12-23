vim.pack.add({ "https://github.com/folke/snacks.nvim" })

-- Options are split by area: dashboard.lua (opening screen), picker.lua
-- (fuzzy finder) and ui.lua (everything else). This file merges them into
-- one setup() call, then wires the dashboard extras and the keymaps.
require("snacks").setup(
	vim.tbl_deep_extend(
		"force",
		require("plugins.snacks.ui"),
		require("plugins.snacks.picker"),
		require("plugins.snacks.dashboard")
	)
)

-- Dashboard section: how long plugin loading took. The clock starts in
-- init.lua (before require("plugins")) and is stamped at VimEnter — i.e.
-- everything startup actually waited on.
-- (snacks' built-in "startup" section needs lazy.stats, which we don't have.)
require("snacks.dashboard").sections.loadtime = function()
	local ms = vim.g.plugins_ms
	if not ms then
		return nil
	end
	return {
		align = "center",
		text = {
			{ "⚡ plugins in ", hl = "footer" },
			{ ("%.0f ms"):format(ms), hl = "special" },
		},
	}
end

require("plugins.snacks.maps")
