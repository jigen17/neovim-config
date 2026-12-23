-- PICKER — fuzzy finder (files/grep/buffers/etc), backs vim.ui.select.

return {
  picker = {
    enabled = true,
    matcher = {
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
}
