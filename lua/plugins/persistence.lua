-- Session persistence (snacks.nvim has no sessions module).
-- Saves automatically on exit; restore is manual, so startup never hijacks
-- your buffers with a session you didn't ask for.
--
-- Loads when the first file is read (so exit-saving is armed), or on a keypress.
local loaded = false
local function load()
	if loaded then
		return
	end
	loaded = true
	vim.pack.add({ "https://github.com/folke/persistence.nvim" })
	require("persistence").setup({
		dir = vim.fn.stdpath("data") .. "/sessions/",
	})
end

vim.api.nvim_create_autocmd("BufReadPre", { once = true, callback = load })

local map = vim.keymap.set
map("n", "<leader>sr", function()
	load()
	require("persistence").load()
end, { desc = "Restore last session" })
map("n", "<leader>sl", function()
	load()
	require("persistence").select()
end, { desc = "Select session to restore" })
map("n", "<leader>sd", function()
	load()
	require("persistence").stop()
end, { desc = "Stop saving session on exit" })
