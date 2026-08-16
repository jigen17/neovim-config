return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	config = function()
		local wk = require("which-key")

		wk.setup({
			preset = "helix",
			delay = 200,
		})

		wk.add({
			-- Window
			{ "<leader>w", group = "window" },
			{ "<leader>wv", "<cmd>vsplit<CR>", desc = "Vertical split" },
			{ "<leader>wh", "<cmd>split<CR>", desc = "Horizontal split" },
			{ "<leader>wd", "<cmd>close<CR>", desc = "Close window" },

			-- Buffer
			{ "<leader>b", group = "buffer" },
			{ "<leader>bn", "<cmd>bnext<CR>", desc = "Next buffer" },
			{ "<leader>bp", "<cmd>bprev<CR>", desc = "Previous buffer" },
			{ "<leader>bd", "<cmd>bdelete<CR>", desc = "Delete buffer" },

			-- Save / Quit
			{ "<leader>q", "<cmd>quit<CR>", desc = "Quit" },
			{ "<leader>Q", "<cmd>quitall<CR>", desc = "Quit all" },

			-- Find (snacks picker – descriptions only, keys in snacks.lua)
			{ "<leader>f", group = "find" },
			{ "<leader><space>", desc = "Find files" },
			{ "<leader>fg", desc = "Live grep" },
			{ "<leader>fb", desc = "Buffers" },
			{ "<leader>fr", desc = "Recent files" },

			-- LSP
			{ "<leader>l", group = "lsp" },
			{
				"gd",
				function()
					vim.lsp.buf.definition()
				end,
				desc = "Go to definition",
			},
			{
				"gr",
				function()
					vim.lsp.buf.references()
				end,
				desc = "References",
			},
			{
				"K",
				function()
					vim.lsp.buf.hover()
				end,
				desc = "Hover documentation",
			},
			{
				"gi",
				function()
					vim.lsp.buf.implementation()
				end,
				desc = "Go to implementation",
			},
			{
				"gD",
				function()
					vim.lsp.buf.declaration()
				end,
				desc = "Go to declaration",
			},
			{
				"gO",
				function()
					vim.lsp.buf.type_definition()
				end,
				desc = "Go to type definition",
			},
			{
				"<leader>ca",
				function()
					vim.lsp.buf.code_action()
				end,
				desc = "Code action",
				mode = { "n", "v" },
			},
			{
				"<leader>rn",
				function()
					vim.lsp.buf.rename()
				end,
				desc = "Rename symbol",
			},

			-- Git (descriptions only – keys in gitsigns.lua)
			{ "<leader>g", group = "git" },
			{ "<leader>lg", desc = "LazyGit" },
			{ "<leader>gb", desc = "Git branches" },
			{ "<leader>gs", desc = "Stage hunk" },
			{ "<leader>gS", desc = "Stage buffer" },
			{ "<leader>gr", desc = "Reset hunk" },
			{ "<leader>gR", desc = "Reset buffer" },
			{ "<leader>gd", desc = "Git diff" },
			{ "<leader>gp", desc = "Preview hunk" },
			{ "<leader>gh", desc = "Inline hunk preview" },
			{ "<leader>gu", desc = "Undo stage hunk" },
			{ "[g", desc = "Previous hunk" },
			{ "]g", desc = "Next hunk" },
			{ "<leader>gl", desc = "Blame line" },
			{ "<leader>gL", desc = "Blame file" },

			-- Trouble (descriptions only – keys in trouble.lua)
			{ "<leader>x", group = "trouble" },
			{ "<leader>xx", desc = "Toggle diagnostics" },
			{ "<leader>xw", desc = "Workspace diagnostics" },
			{ "<leader>xd", desc = "Document diagnostics" },
			{ "<leader>xq", desc = "Quickfix list" },
			{ "<leader>xl", desc = "Location list" },
			{ "<leader>xr", desc = "LSP references" },

			-- Toggle / Theme
			{ "<leader>t", group = "toggle/theme" },
			{ "<leader>th", desc = "Change colorscheme" },
			{ "<leader>td", desc = "TODO comments" },

			-- Snacks misc (descriptions only – keys in snacks.lua)
			{ "<leader>e", desc = "Toggle file explorer" },
			{ "<leader>nc", desc = "Neovim config files" },
			{ "<leader>hp", desc = "Help pages" },
			{ "<leader>mp", desc = "Man pages" },
			{ "<leader>kp", desc = "View keymaps" },

			-- Aerial (descriptions only – keys in aerial.lua)
			{ "<leader>a", group = "code outline" },
			{ "<leader>a", desc = "Toggle code outline" },
			{ "<leader>as", desc = "Toggle aerial symbols" },
		})
	end,
}
