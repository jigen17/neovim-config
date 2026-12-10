vim.pack.add({ "https://github.com/folke/snacks.nvim" })

-- Font Awesome glyphs from the Nerd Font private-use area
local icon = {
  search = vim.fn.nr2char(0xf002),
  file = vim.fn.nr2char(0xf15b),
  text = vim.fn.nr2char(0xf0f6),
  history = vim.fn.nr2char(0xf1da),
  gear = vim.fn.nr2char(0xf013),
  power = vim.fn.nr2char(0xf011),
}

require("snacks").setup({
  -- ============================================================
  -- INPUT — dressing.nvim-style floating vim.ui.input replacement
  -- ============================================================
  input = {
    enabled = true,
    icon = icon.search .. " ",
    icon_pos = "left",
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
      frecency = true, -- "frequency" is not a snacks option and is ignored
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
    icons = {
      git = {
        enabled   = true,
        commit    = "󰜘 ",
        staged    = "A ",
        added     = "A ",
        deleted   = "D ",
        ignored   = "I ",
        modified  = "M ",
        renamed   = "R ",
        unmerged  = "C ",
        untracked = "U "
      },
    },
  },

  -- ============================================================
  -- DASHBOARD — startup screen
  -- ============================================================
  dashboard = {
    enabled = true,
    preset = {
      header = [[
                      ⢀⣀⣀⣀⣀⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣤⣶⣾⣿⡿⣿⡿⣿⢿⣿⣿⣿⣶⣦⣄⡀⠀⠀⠀⠀⠀⡀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣤⣾⣿⣟⣯⣿⢾⣽⡷⣿⢯⣿⢾⣳⡿⣞⣿⣻⣿⣷⣦⡠⠚⠉⠉⠙⢦⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣾⣿⢯⣷⣻⣽⣾⣟⣷⣿⣯⣿⢯⣿⣯⣟⣿⣳⣟⣿⣿⡿⣿⡷⠀⠀⠀⠀⢳
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⡿⣽⡿⠟⠛⠉⠉⠀⠀⠀⠉⠉⠉⠉⠉⠉⠉⠛⠿⣾⣿⣯⠹⣅⠀⠀⢀⡰⠏
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣿⣿⠟⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡀⠀⠀⠀⠀⠀⠀⠀⠹⣿⡇⠈⠉⠉⠉⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⡼⠋⠀⠀⠀⠀⠀⢀⣠⠴⠒⠒⠚⠉⠉⠉⠉⠓⠒⠦⠤⣀⠀⠀⠉⢣⡀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡞⠁⠀⠀⣀⡤⠴⠚⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢳⡀⠀⠀⢳⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡇⠀⢀⠞⠁⠀⠀⠀⣀⣀⠀⠀⠀⠀⠀⠀⠀⣀⣀⡀⠀⠀⠀⠀⢹⡀⠀⡼⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⢦⡼⠀⠀⠀⢠⣿⣟⠉⢱⡀⠀⠀⠀⠀⣾⠉⢹⣿⡆⠀⠀⠈⠈⣇⠞⠁⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢧⠀⠀⣴⣻⢿⣽⣿⠿⠁⣄⠀⣠⠀⠻⣿⣿⣽⡟⣦⠀⠀⢸⠋⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⢆⠀⠈⠃⠛⠃⠀⠀⠀⠈⠉⠁⠀⠀⠀⠈⠓⠙⠁⠀⣠⠋⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢈⣷⣦⣄⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣠⣤⣤⣴⣾⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢿⣿⣻⡿⣿⢿⡿⣿⢿⡿⣿⡿⣿⡿⣿⢿⣟⣿⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⠋⠉⠛⠿⠿⣯⣿⣟⣯⣿⣷⣿⣯⣿⣽⣿⣞⠋⠉⢷⡀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⠇⠀⠀⠀⠀⠀⠀⠀⠀⣰⣤⡀⠀⠌⣿⡿⣯⣿⡆⠀⠊⢣⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⠀⠀⠀⠀⠀⠀⠀⠀⠀⠻⠿⠃⠀⠀⣿⣿⣻⢾⣿⠀⢸⢸⡄⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⣆⠀⠀⠀⠀⠀⠀⠀⠀⣤⣦⡀⠀⠆⣿⣿⡽⣟⣿⠀⠄⡼⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⠦⣐⠀⠀⠀⠀⠀⠀⠻⠟⠃⠀⢂⠻⠿⠽⠟⠁⣀⠜⠁⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠙⠒⠮⠤⢤⣄⣀⣀⣀⣀⣀⣤⠤⠴⠖⠊⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
      ]],
      keys = {
        { icon = icon.search .. " ",  key = "f", desc = "Find File",    action = ":lua Snacks.dashboard.pick('files')" },
        { icon = icon.file .. " ",    key = "n", desc = "New File",     action = ":ene | startinsert" },
        { icon = icon.text .. " ",    key = "g", desc = "Find Text",    action = ":lua Snacks.dashboard.pick('grep')" },
        { icon = icon.history .. " ", key = "r", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('recent')" },
        { icon = icon.gear .. " ",    key = "c", desc = "Config",       action = ":lua Snacks.dashboard.pick('files', { cwd = vim.fn.stdpath('config') })" },
        { icon = icon.power .. " ",   key = "q", desc = "Quit",         action = ":qa" },
      },
    },
    sections = {
      -- LEFT PANE
      {
        pane = 1,
        section = "header",
      },
      {
        pane = 1,
        section = "keys",
        indent = 1,
        gap = 1,
        padding = 2,
      },

      -- RIGHT PANE
      {
        pane = 2,
        section = "terminal",
        enabled = vim.fn.executable("colorscript") == 1,
        cmd = "colorscript -e square; sleep .1",
        height = 5,
        padding = 1,
      },
      {
        pane = 2,
        icon = icon.history .. " ",
        title = "Recent Files",
        section = "recent_files",
        padding = 1,
      },
      {
        pane = 2,
        limit = 5,
        icon = icon.file .. " ",
        title = "Projects",
        section = "projects",
        padding = 1,
      },
      {
        pane = 2,
        icon = icon.text .. " ",
        title = "Git Status",
        section = "terminal",
        enabled = function()
          return require("snacks").git.get_root() ~= nil
        end,
        cmd = "git status --short --branch --renames",
        height = 5,
        padding = 1,
        ttl = 5 * 60,
        indent = 3,
      },
    },
  },

  -- ============================================================
  -- QUICKFILE — render the file before plugins fully attach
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
  -- TERMINAL — floating/split terminal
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
  -- IMAGE — render images inline (markdown, latex, etc.)
  -- ============================================================
  image = {
    enabled = true,
  },

  -- ============================================================
  -- STYLES — override float appearance per-module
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
})

local map = vim.keymap.set

-- Core pickers
map("n", "<leader><space>", function()
  Snacks.picker.files({ cwd = vim.fn.getcwd() })
end, { desc = "Find Files (cwd)" })
map("n", "<leader>fg", function()
  Snacks.picker.grep()
end, { desc = "Live Grep (Snacks)" })
map("n", "<leader>fb", function()
  Snacks.picker.buffers()
end, { desc = "List Buffers (Snacks)" })
map("n", "<leader>fr", function()
  Snacks.picker.recent()
end, { desc = "Recent Files (Snacks)" })

-- Explorer + Git
map("n", "<leader>e", function()
  Snacks.explorer()
end, { desc = "Toggle File Explorer" })
map("n", "<leader>lg", function()
  Snacks.lazygit()
end, { desc = "LazyGit (Snacks)" })
map("n", "<leader>gb", function()
  Snacks.picker.git_branches({ layout = "select" })
end, { desc = "Switch Git Branch" })
map("n", "<leader>go", function()
  Snacks.gitbrowse()
end, { desc = "Open Git Remote in Browser" })

-- Colorschemes
map("n", "<leader>th", function()
  Snacks.picker.colorschemes({ layout = "ivy" })
end, { desc = "Switch Colorscheme" })

-- Help & Docs
map("n", "<leader>hp", function()
  Snacks.picker.help()
end, { desc = "Help Pages" })
map("n", "<leader>mp", function()
  Snacks.picker.man()
end, { desc = "Man Pages" })
map("n", "<leader>kp", function()
  Snacks.picker.keymaps({ layout = "ivy" })
end, { desc = "View Keymaps" })

-- Config files
map("n", "<leader>nc", function()
  Snacks.picker.files({ cwd = vim.fn.stdpath("config") })
end, { desc = "Neovim Config Files" })

-- Terminal
map({ "n", "t" }, "<leader>ft", function()
  Snacks.terminal()
end, { desc = "Toggle Terminal (Snacks)" })

-- Zen mode
map("n", "<leader>z", function()
  Snacks.zen()
end, { desc = "Toggle Zen Mode" })

-- Word references
map("n", "]]", function()
  Snacks.words.jump(1)
end, { desc = "Next Reference" })
map("n", "[[", function()
  Snacks.words.jump(-1)
end, { desc = "Prev Reference" })

-- Notification history
map("n", "<leader>nh", function()
  Snacks.notifier.show_history()
end, { desc = "Notification History" })
