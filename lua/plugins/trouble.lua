return {
  "folke/trouble.nvim",
  cmd = { "Trouble", "TroubleToggle" },
  keys = {
    {
      "<leader>xx",
      function()
        require("trouble").toggle()
      end,
      desc = "Trouble: toggle (diagnostics)",
    },
    {
      "<leader>xw",
      function()
        require("trouble").toggle("workspace_diagnostics")
      end,
      desc = "Trouble: workspace diagnostics",
    },
    {
      "<leader>xd",
      function()
        require("trouble").toggle("document_diagnostics")
      end,
      desc = "Trouble: document diagnostics",
    },
    {
      "<leader>xq",
      function()
        require("trouble").toggle("quickfix")
      end,
      desc = "Trouble: quickfix list",
    },
    {
      "<leader>xl",
      function()
        require("trouble").toggle("loclist")
      end,
      desc = "Trouble: location list",
    },
    {
      "<leader>xr",
      function()
        require("trouble").toggle("lsp_references")
      end,
      desc = "Trouble: LSP references",
    },
  },
  opts = {
    focus = true,
    modes = {
      lsp_references = {
        params = {
          include_declaration = true,
        },
      },
    },
  },
}
