vim.pack.add({ "https://github.com/folke/which-key.nvim" })

require("which-key").setup({
  preset = "helix",
  delay = 200,
  -- icons come from nvim-web-devicons (lua/plugins/icons.lua)
  icons = {
    breadcrumb = "»",
    separator = "➜",
    group = "+",
  },
  -- Every leader map lives under one of these groups:
  -- c = Code, l = LSP, f = Find, g = Git, u = UI, b = Buffers,
  -- w = Windows, s = Session.
  spec = {
    { "<leader>b", group = "Buffers" },
    { "<leader>c", group = "Code" },
    { "<leader>f", group = "Find" },
    { "<leader>g", group = "Git" },
    { "<leader>l", group = "LSP" },
    { "<leader>s", group = "Session" },
    { "<leader>u", group = "UI" },
    { "<leader>w", group = "Windows" },
  },
})
