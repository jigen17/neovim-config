return {
	{
		"folke/snacks.nvim",
		priority = 1000,
		lazy = false,
		---@type snacks.Config
		opts = {
			-- ============================================================
			-- INPUT — dressing.nvim-style floating vim.ui.input replacement
			-- ============================================================
			input = {
				enabled = true,
				icon = " ",
				icon_pos = "left", -- was "icons_pos" — typo, silently ignored before
				prompt_pos = "title",
				win = {
					style = "input",
				},
			},

			-- ============================================================
			-- EXPLORER — netrw replacement, file tree in the picker UI
			-- ============================================================
			explorer = {
				enabled = true,
				replace_netrw = true,
				trash = true,
				hidden = true,
				layout = {
					cycle = false,
				},
			},

			-- ============================================================
			-- PICKER — fuzzy finder (files/grep/buffers/etc), backs vim.ui.select
			-- ============================================================
			picker = {
				enabled = true,
				matchers = {
					frequency = true,
					cwd_bonus = true,
				},
				formatters = {
					file = {
						filename_first = true,
						icon_width = 2,
					},
				},
				layout = {
					preset = "telescope",
					cycle = false,
				},
			},

			-- ============================================================
			-- DASHBOARD — startup screen
			-- ============================================================
			dashboard = {
				enabled = true,
				sections = {
					{
						section = "header",
					},
					{
						pane = 2,
						section = "terminal",
						cmd = "colorscript -e square; sleep .1",
						height = 5,
						padding = 1,
					},
					{
						pane = 1,
						section = "keys",
						indent = 1,
						gap = 0,
						padding = 2,
					},
					{
						pane = 1,
						icon = "",
						title = "Recent Files",
						section = "recent_files",
						padding = 2,
					},
					{
						pane = 1,
						limit = 5,
						icon = "",
						title = "Projects",
						section = "projects",
						padding = 2,
					},
					{
						pane = 2,
						icon = " ",
						title = "Git Status",
						section = "terminal",
						enabled = function()
							return Snacks.git.get_root() ~= nil
						end,
						cmd = "git status --short --branch --renames",
						height = 5,
						padding = 1,
						ttl = 5 * 60,
						indent = 3,
					},
					{
						section = "startup",
					},
				},
			},

			-- ============================================================
			-- QUICKFILE — render the file before plugins fully attach (perceived speed)
			-- ============================================================
			quickfile = {
				enabled = true,
				exclude = { "latex" },
			},

			-- ============================================================
			-- BIGFILE — disable treesitter/LSP/etc above a size threshold
			-- ============================================================
			bigfile = {
				enabled = true,
				size = 1.5 * 1024 * 1024, -- 1.5MB
			},

			-- ============================================================
			-- NOTIFIER — replaces vim.notify with floating notifications
			-- ============================================================
			notifier = {
				enabled = true,
				timeout = 3000,
				style = "fancy",
			},

			-- ============================================================
			-- INDENT — indent guides with animated scope highlight
			-- ============================================================
			indent = {
				enabled = true,
				animate = {
					enabled = true,
				},
			},

			-- ============================================================
			-- SCOPE — current indent-scope detection (used by indent + others)
			-- ============================================================
			scope = {
				enabled = true,
			},

			-- ============================================================
			-- SCROLL — smooth scrolling
			-- ============================================================
			scroll = {
				enabled = true,
			},

			-- ============================================================
			-- STATUSCOLUMN — custom fold/sign/number column
			-- ============================================================
			statuscolumn = {
				enabled = true,
			},

			-- ============================================================
			-- WORDS — auto-highlight LSP references under cursor, [[ ]] to jump
			-- ============================================================
			words = {
				enabled = true,
			},

			-- ============================================================
			-- TERMINAL — floating/split terminal (could replace toggleterm)
			-- ============================================================
			terminal = {
				win = {
					style = "terminal",
					border = "rounded",
				},
			},

			-- ============================================================
			-- GITBROWSE — open current line/file on GitHub/GitLab in browser
			-- ============================================================
			gitbrowse = {
				enabled = true,
			},

			-- ============================================================
			-- LAZYGIT — integrated lazygit terminal, theme-matched
			-- ============================================================
			lazygit = {
				config = {
					os = {
						editPreset = "nvim-remote",
					},
				},
			},

			-- ============================================================
			-- ZEN — distraction-free single-window mode
			-- ============================================================
			zen = {
				toggles = {
					dim = true,
					git_signs = false,
					mini_diff_signs = false,
				},
			},

			-- ============================================================
			-- IMAGE — render images inline (markdown, latex, etc.) if kitty/wezterm-capable
			-- ============================================================
			image = {
				enabled = true,
			},

			-- ============================================================
			-- STYLES — override float appearance per-module
			-- dressing.nvim-style rounded, centered, titled float for input
			-- ============================================================
			styles = {
				input = {
					border = "rounded",
					title_pos = "center",
					relative = "editor",
					position = "float",
					row = 2,
					width = 60,
					height = 1,
				},
				notification = {
					border = "rounded",
				},
			},
		},

		keys = { -- Core pickers
			{
				"<leader><space>",
				function()
					Snacks.picker.files({
						cwd = vim.fn.getcwd(),
					})
				end,
				desc = "Find Files (cwd)",
			},
			{
				"<leader>fg",
				function()
					Snacks.picker.grep()
				end,
				desc = "Live Grep (Snacks)",
			},
			{
				"<leader>fb",
				function()
					Snacks.picker.buffers()
				end,
				desc = "List Buffers (Snacks)",
			},
			{
				"<leader>fr",
				function()
					Snacks.picker.recent()
				end,
				desc = "Recent Files (Snacks)",
			}, -- Explorer + Git
			{
				"<leader>e",
				function()
					Snacks.explorer()
				end,
				desc = "Toggle File Explorer",
			},
			{
				"<leader>lg",
				function()
					Snacks.lazygit()
				end,
				desc = "LazyGit (Snacks)",
			},
			{
				"<leader>gb",
				function()
					Snacks.picker.git_branches({
						layout = "select",
					})
				end,
				desc = "Switch Git Branch",
			},
			{
				"<leader>go",
				function()
					Snacks.gitbrowse()
				end,
				desc = "Open Git Remote in Browser",
			}, -- Colorschemes
			{
				"<leader>th",
				function()
					Snacks.picker.colorschemes({
						layout = "ivy",
					})
				end,
				desc = "Switch Colorscheme",
			}, -- Help & Docs
			{
				"<leader>hp",
				function()
					Snacks.picker.help()
				end,
				desc = "Help Pages",
			},
			{
				"<leader>mp",
				function()
					Snacks.picker.man()
				end,
				desc = "Man Pages",
			},
			{
				"<leader>kp",
				function()
					Snacks.picker.keymaps({
						layout = "ivy",
					})
				end,
				desc = "View Keymaps",
			}, -- Config Files
			{
				"<leader>nc",
				function()
					Snacks.picker.files({
						cwd = vim.fn.stdpath("config"),
					})
				end,
				desc = "Neovim Config Files",
			}, -- Terminal (new — floats via snacks instead of toggleterm)
			{
				"<leader>ft",
				function()
					Snacks.terminal()
				end,
				desc = "Toggle Terminal (Snacks)",
				mode = { "n", "t" },
			}, -- Zen mode
			{
				"<leader>z",
				function()
					Snacks.zen()
				end,
				desc = "Toggle Zen Mode",
			}, -- Word references
			{
				"]]",
				function()
					Snacks.words.jump(1)
				end,
				desc = "Next Reference",
			},
			{
				"[[",
				function()
					Snacks.words.jump(-1)
				end,
				desc = "Prev Reference",
			}, -- Notification history
			{
				"<leader>nh",
				function()
					Snacks.notifier.show_history()
				end,
				desc = "Notification History",
			},
		},
	} --[[ 	{
		"folke/todo-comments.nvim",
		event = { "BufReadPre", "BufNewFile" },
		keys = {
			{
				"<leader>td",
				function()
					Snacks.picker.todo_comments({
						keywords = { "TODO", "FIX", "FIXME", "HACK", "BUG", "NOTE", "WARN", "PERF", "TEST" },
					})
				end,
				desc = "TODO/FIX/FIXME/BUG/HACK",
			},
		},
	}, ]],
}
