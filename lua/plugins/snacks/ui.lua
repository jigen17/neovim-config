-- UI — input, explorer, notifications, terminal, zen and the float styles.

return {
  -- INPUT — dressing.nvim-style floating vim.ui.input replacement
  input = {
    enabled = true,
    icon = vim.fn.nr2char(0xf002) .. " ",
    icon_pos = "left",
    prompt_pos = "title",
    win = {
      style = "input",
    },
  },

  -- EXPLORER — netrw replacement, file tree in the picker UI
  explorer = {
    enabled = true,
    replace_netrw = true,
    trash = true,
    hidden = true,
    layout = {
      cycle = false,
    },
  },

  -- QUICKFILE — render the file before plugins fully attach
  quickfile = {
    enabled = true,
    exclude = { "latex" },
  },

  -- BIGFILE — disable treesitter/LSP/etc above a size threshold
  bigfile = {
    enabled = true,
    size = 1.5 * 1024 * 1024, -- 1.5MB
  },

  -- NOTIFIER — replaces vim.notify with floating notifications
  notifier = {
    enabled = true,
    timeout = 3000,
    style = "fancy",
  },

  -- INDENT — indent guides with animated scope highlight
  indent = {
    enabled = true,
    animate = {
      enabled = true,
    },
  },

  -- SCOPE — current indent-scope detection (used by indent + others)
  scope = {
    enabled = true,
  },

  -- SCROLL — smooth scrolling
  scroll = {
    enabled = true,
  },

  -- STATUSCOLUMN — custom fold/sign/number column
  statuscolumn = {
    enabled = true,
  },

  -- WORDS — auto-highlight LSP references under cursor, [[ ]] to jump
  words = {
    enabled = true,
  },

  -- TERMINAL — floating/split terminal
  terminal = {
    win = {
      style = "terminal",
      border = "rounded",
    },
  },

  -- GITBROWSE — open current line/file on GitHub/GitLab in browser
  gitbrowse = {
    enabled = true,
  },

  -- LAZYGIT — integrated lazygit terminal, theme-matched
  lazygit = {
    config = {
      os = {
        editPreset = "nvim-remote",
      },
    },
  },

  -- ZEN — distraction-free single-window mode
  zen = {
    toggles = {
      dim = true,
      git_signs = false,
      mini_diff_signs = false,
    },
  },

  -- IMAGE — render images inline (markdown, latex, etc.)
  image = {
    enabled = true,
  },

  -- STYLES — override float appearance per-module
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
}
