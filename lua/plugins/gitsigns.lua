vim.pack.add({ "https://github.com/lewis6991/gitsigns.nvim" })

require("gitsigns").setup({
  signs = {
    add          = { text = "┃" },
    change       = { text = "┃" },
    delete       = { text = "_" },
    topdelete    = { text = "‾" },
    changedelete = { text = "~" },
    untracked    = { text = "┆" },
  },
  signs_staged = {
    add          = { text = "┃" },
    change       = { text = "┃" },
    delete       = { text = "_" },
    topdelete    = { text = "‾" },
    changedelete = { text = "~" },
    untracked    = { text = "┆" },
  },
  signs_staged_enable = true,
  signcolumn = true,
  numhl = false,
  linehl = false,
  word_diff = false, -- Toggle with <leader>gw for intra-line highlights
  watch_gitdir = {
    follow_files = true,
  },
  auto_attach = true,
  attach_to_untracked = true, -- Helpful so untracked files show signs right away
  current_line_blame = false, -- Toggle with <leader>gb (VS Code GitLens style)
  current_line_blame_opts = {
    virt_text = true,
    virt_text_pos = "eol",
    delay = 300, -- Snappier than 1000ms when moving through lines
    ignore_whitespace = false,
    virt_text_priority = 100,
    use_focus = true,
  },
  current_line_blame_formatter = "<author>, <author_time:%R> · <summary>",
  sign_priority = 6,
  update_debounce = 100,
  max_file_length = 40000,
  preview_config = {
    border = "rounded",
    style = "minimal",
    relative = "cursor",
    row = 0,
    col = 1,
  },

  on_attach = function(bufnr)
    local gs = require("gitsigns")

    local function map(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = "GitSigns: " .. desc })
    end

    -- Jump between changes (preserves ]c/[c in diff mode)
    map("n", "]c", function()
      if vim.wo.diff then
        vim.cmd.normal({ "]c", bang = true })
      else
        gs.nav_hunk("next")
      end
    end, "Next hunk")

    map("n", "[c", function()
      if vim.wo.diff then
        vim.cmd.normal({ "[c", bang = true })
      else
        gs.nav_hunk("prev")
      end
    end, "Previous hunk")

    -- Stage / revert hunks & whole buffer (works on visual selections too)
    map({ "n", "v" }, "<leader>hs", function()
      gs.stage_hunk()
    end, "Stage hunk")

    map({ "n", "v" }, "<leader>hr", function()
      gs.reset_hunk()
    end, "Reset hunk")

    map("n", "<leader>hS", gs.stage_buffer, "Stage buffer")
    map("n", "<leader>hu", gs.undo_stage_hunk, "Undo stage hunk")
    map("n", "<leader>hR", gs.reset_buffer, "Reset buffer")

    -- Preview & diff (closest to VS Code peek/diff editor)
    map("n", "<leader>hp", gs.preview_hunk_inline, "Preview hunk inline")
    map("n", "<leader>hP", gs.preview_hunk, "Preview hunk popup")
    map("n", "<leader>hd", gs.diffthis, "Diff against index")
    map("n", "<leader>hD", function()
      gs.diffthis("~")
    end, "Diff against last commit")

    -- Blame & changed-files list
    map("n", "<leader>hb", function()
      gs.blame_line({ full = true })
    end, "Blame line popup")
    map("n", "<leader>gb", gs.toggle_current_line_blame, "Toggle inline blame")
    map("n", "<leader>gw", gs.toggle_word_diff, "Toggle word diff")
    map("n", "<leader>gq", function()
      gs.setqflist("all")
    end, "All repo changes to quickfix")

    -- Text object: operate on a hunk like `vih`, `dih`, `yih`
    map({ "o", "x" }, "ih", ":<C-U>Gitsigns select_hunk<CR>", "Select hunk")
  end,
})
