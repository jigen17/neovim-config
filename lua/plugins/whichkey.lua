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
  spec = {
    { "<leader>f", group = "Find / File" },
    { "<leader>g", group = "Git" },
    { "<leader>l", group = "LSP" },
    { "<leader>t", group = "Toggle / Theme" },
    { "<leader>n", group = "Neovim" },
    { "<leader>h", group = "Help" },
    { "<leader>k", group = "Keymaps" },
    { "<leader>m", group = "Man" },
    { "<leader>c", group = "Code" },
    { "<leader>s", group = "Session" },
  },
})
