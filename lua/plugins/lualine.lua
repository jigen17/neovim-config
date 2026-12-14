vim.pack.add({
  "https://github.com/nvim-tree/nvim-web-devicons",
  "https://github.com/nvim-lualine/lualine.nvim",
})

require("lualine").setup({
  options = {
    theme = "auto",
    globalstatus = true,
    component_separators = "",
    section_separators = { left = "\u{e0b4}", right = "\u{e0b6}" },
    disabled_filetypes = {
      statusline = { "dashboard", "alpha", "ministarter", "snacks_dashboard" },
    },
  },
  sections = {
    lualine_a = {
      { "mode", icon = "\u{e62b}" },
    },
    lualine_b = {
      { "branch", icon = "\u{e0a0}" },
      {
        "diff",
        symbols = { added = "\u{f0fe} ", modified = "\u{f14b} ", removed = "\u{f146} " },
      },
      {
        "diagnostics",
        sources = { "nvim_diagnostic" },
        symbols = {
          error = "\u{f057} ",
          warn = "\u{f071} ",
          info = "\u{f05a} ",
          hint = "\u{f0eb} ",
        },
      },
    },
    lualine_c = {
      "%=",
      {
        "filetype",
        colored = false,
        color = { fg = "#1e1e2e", bg = "#89b4fa", gui = "bold" },
        separator = { left = "\u{e0b6}", right = "\u{e0b4}" },
        padding = { left = 1, right = 1 },
      },
    },
    lualine_x = {},
    lualine_y = {
      {
        "lsp_status",
        icon = "\u{f085}",
        cond = function()
          return vim.o.columns > 100
        end,
      },
      {
        function()
          local ok, conform = pcall(require, "conform")
          if not ok then
            return ""
          end
          local formatters, use_lsp = conform.list_formatters_to_run(0)
          if #formatters > 0 then
            return table.concat(
              vim.tbl_map(function(f)
                return f.name
              end, formatters),
              ", "
            )
          end
          return use_lsp and "lsp fmt" or ""
        end,
        icon = "\u{f0d0}",
        cond = function()
          return vim.o.columns > 100
        end,
      },
    },
    lualine_z = {
      { "location", icon = "\u{e0a1}" },
    },
  },
  tabline = {
    lualine_a = {
      {
        "buffers",
        section_separators = { left = "", right = "" },
        component_separators = { left = "", right = "" },
        symbols = { modified = " \u{25cf}", alternate_file = "" },
        buffers_color = {
          active = "lualine_a_normal",
          inactive = "lualine_b_normal",
        },
      },
    },
  },
  extensions = { "lazy", "fzf" },
})
