return {
  "numToStr/Comment.nvim",
  keys = {
    { "gc", mode = { "n", "v" }, desc = "Comment toggle linewise" },
    { "gb", mode = { "n", "v" }, desc = "Comment toggle blockwise" },
    { "gcc", mode = { "n" }, desc = "Comment toggle current line" },
    { "gco", mode = { "n" }, desc = "Comment insert next line" },
    { "gcO", mode = { "n" }, desc = "Comment insert previous line" },
    { "gcA", mode = { "n" }, desc = "Comment insert end of line" },
  },
  opts = {
    padding = true,
    sticky = true,
    ignore_blank_line = true,
  },
}
