return {
	"stevearc/conform.nvim",

	event = { "BufWritePre" },

	cmd = { "ConformInfo" },

	keys = {
		{
			"<leader>f",
			function()
				require("conform").format({
					async = true,
					lsp_fallback = true,
				})
			end,
			mode = "",
			desc = "Format buffer",
		},
	},

	opts = {
		notify_on_error = true,

		format_on_save = function(bufnr)
			return {
				timeout_ms = 1000,
				lsp_fallback = true,
			}
		end,

		formatters_by_ft = {
			lua = { "stylua" },

			javascript = { "prettierd", "prettier" },
			typescript = { "prettierd", "prettier" },
			javascriptreact = { "prettierd", "prettier" },
			typescriptreact = { "prettierd", "prettier" },

			json = { "prettierd", "prettier" },
			yaml = { "prettierd", "prettier" },
			markdown = { "prettierd", "prettier" },

			python = { "black" },

			rust = { "rustfmt" },

			go = { "gofmt" },

			c = { "clang_format" },
			cpp = { "clang_format" },

			nix = { "alejandra" },

			sh = { "shfmt" },

			["_"] = { "trim_whitespace" },
		},

		formatters = {
			shfmt = {
				prepend_args = { "-i", "2" },
			},
		},
	},
}
