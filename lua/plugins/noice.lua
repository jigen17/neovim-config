vim.pack.add({
	"https://github.com/folke/noice.nvim",
	"https://github.com/MunifTanjim/nui.nvim",
})

require("noice").setup({
	lsp = {
		-- render LSP markdown (hover/signature) through noice
		override = {
			["vim.lsp.util.convert_input_to_markdown_lines"] = true,
			["vim.lsp.util.stylize_markdown"] = true,
			["cmp.entry.get_documentation"] = true, -- inert unless nvim-cmp is used
		},
		progress = {
			enabled = true,
			view = "mini",
		},
		hover = {
			enabled = true,
			silent = true,
		},
		signature = {
			enabled = true,
			auto_open = {
				-- blink.cmp already auto-opens signature help while typing;
				-- keep noice for manual `gs` only to avoid duplicate popups.
				enabled = false,
			},
		},
	},
	messages = {
		enabled = true,
		-- "notify" needs nvim-notify; snacks already owns vim.notify, so keep
		-- these on the dependency-free mini view.
		view = "mini",
		view_error = "mini",
		view_warn = "mini",
		view_history = "messages",
		view_search = "virtualtext",
	},
	presets = {
		bottom_search = true,
		command_palette = true,
		long_message_to_split = true,
		inc_rename = false,
		lsp_doc_border = true,
	},
	routes = {
		{
			filter = {
				event = "msg_show",
				any = {
					{ find = "%d+L, %d+B" },
					{ find = "; after #%d+" },
					{ find = "; before #%d+" },
				},
			},
			view = "mini",
		},
	},
})

local map = vim.keymap.set

-- execute the current cmdline and show its output in a popup
map("c", "<S-Enter>", function()
	require("noice").redirect(vim.fn.getcmdline())
end, { desc = "Redirect Cmdline" })

-- scroll LSP hover/signature docs with <c-f>/<c-b>, otherwise fall through.
-- Normal/select only: blink.cmp owns <c-f>/<c-b> in insert mode for its own docs.
map({ "n", "s" }, "<c-f>", function()
	if not require("noice.lsp").scroll(4) then
		return "<c-f>"
	end
end, { silent = true, expr = true, desc = "Scroll Forward" })
map({ "n", "s" }, "<c-b>", function()
	if not require("noice.lsp").scroll(-4) then
		return "<c-b>"
	end
end, { silent = true, expr = true, desc = "Scroll Backward" })
