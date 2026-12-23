vim.pack.add({
  "https://github.com/nvim-tree/nvim-web-devicons",
  "https://github.com/nvim-lualine/lualine.nvim",
})

-- The whole center renders as ONE pill: shared bg, no separators between the
-- components, rounded cap opens on the filetype and closes on the formatter.
local pill = { fg = "#1e1e2e", bg = "#89b4fa", gui = "bold" }

require("lualine").setup({
  options = {
    theme = "auto",
    globalstatus = true,
    component_separators = "",
    section_separators = { left = "\u{e0b4}", right = "\u{e0b6}" },
    disabled_filetypes = {
      statusline = { "dashboard", "alpha", "ministarter", "snacks_dashboard" },
      winbar = { "dashboard", "alpha", "ministarter", "snacks_dashboard" },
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
      -- One continuous pill: every component shares the same bg with no
      -- separators between them; a rounded cap opens on the filetype and
      -- closes on the formatter. draw_empty keeps that closing cap alive
      -- even when the formatter has nothing to show, so the pill is never
      -- left open (narrow screens just drop the middle contents).
      {
        "filetype",
        colored = false,
        color = pill,
        separator = { left = "\u{e0b6}", right = "" },
        padding = { left = 1, right = 1 },
      },
      {
        "lsp_status",
        icon = "\u{f085}",
        color = pill,
        fmt = function(s)
          return vim.o.columns > 100 and s or ""
        end,
      },
      {
        function()
          if vim.o.columns <= 100 then
            return ""
          end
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
        color = pill,
        draw_empty = true,
        separator = { left = "", right = "\u{e0b4}" },
        padding = { left = 1, right = 1 },
      },
    },
    lualine_x = {},
    lualine_y = {},
    lualine_z = {
      { "progress" },
      { "location", icon = "\u{e0a1}" },
    },
  },
  winbar = {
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
        -- lualine force-appends the *current* buffer to the tab list whenever
        -- it isn't a listed buffer (picker input, dashboard, ...) — without
        -- these labels that phantom tab renders as [No Name].
        filetype_names = {
          snacks_dashboard = "Dashboard",
          snacks_layout_box = "Picker",
          snacks_picker_input = "Picker",
          snacks_picker_list = "Picker",
          snacks_picker_preview = "Preview",
        },
        fmt = function(name, buf)
          -- nameless scratch buffers (:enew, dashboard "New File") land in the
          -- same phantom slot with filetype "" — label them too
          if name == "[No Name]" and buf.filetype == "" then
            return "Scratch"
          end
          return name
        end,
      },
    },
  },
  inactive_winbar = {
    lualine_a = {
      {
        "buffers",
        section_separators = { left = "", right = "" },
        component_separators = { left = "", right = "" },
        symbols = { modified = " \u{25cf}", alternate_file = "" },
        buffers_color = {
          active = "lualine_b_normal",
          inactive = "lualine_c_normal",
        },
        filetype_names = {
          snacks_dashboard = "Dashboard",
          snacks_layout_box = "Picker",
          snacks_picker_input = "Picker",
          snacks_picker_list = "Picker",
          snacks_picker_preview = "Preview",
        },
        fmt = function(name, buf)
          if name == "[No Name]" and buf.filetype == "" then
            return "Scratch"
          end
          return name
        end,
      },
    },
  },
  extensions = { "lazy", "fzf" },
})
