-- DASHBOARD — the opening screen: header, key rows, git status pane.

-- Font Awesome glyphs from the Nerd Font private-use area
local icon = {
  search = vim.fn.nr2char(0xf002),
  file = vim.fn.nr2char(0xf15b),
  text = vim.fn.nr2char(0xf0f6),
  history = vim.fn.nr2char(0xf1da),
  gear = vim.fn.nr2char(0xf013),
  power = vim.fn.nr2char(0xf011),
}

return {
  dashboard = {
    enabled = true,
    width = 44,   -- keeps left & right columns tight and centered
    pane_gap = 6, -- clean breathing room between left and right panes
    row = 3,      -- outer top/bottom margin
    preset = {
      header = [[
                      ⢀⣀⣀⣀⣀⡀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⣤⣶⣾⣿⡿⣿⡿⣿⢿⣿⣿⣿⣶⣦⣄⡀⠀⠀⠀⠀⠀⠀⡀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣤⣾⣿⣟⣯⣿⢾⣽⡷⣿⢯⣿⢾⣳⡿⣞⣿⣻⣿⣷⣦⡠⠚⠉⠉⠙⢦⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣠⣾⣿⢯⣷⣻⣽⣾⣟⣷⣿⣯⣿⢯⣿⣯⣟⣿⣳⣟⣿⣿⡿⣿⣷⠀⠀⠀⠀⢳
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⣿⡿⣽⡿⠟⠛⠉⠉⠀⠀⠀⠉⠉⠉⠉⠉⠉⠉⠉⠛⠿⣾⣿⣯⠹⣅⠀⠀⢀⡰⠏
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⣿⣿⠟⠉⠀⠀⠀⠀⠀⠀⠀⠀⡀⠀⠀⠀⠀⠀⠀⠀⠹⣿⡇⠈⠉⠉⠉⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⡼⠋⠀⠀⠀⠀⠀⢀⣠⠴⠒⠒⠚⠉⠉⠉⠉⠓⠒⠦⠤⣀⠀⠀⠉⢣⡀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡞⠁⠀⠀⣀⡤⠴⠚⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⢳⡀⠀⠀⢳⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡇⠀⢀⠞⠁⠀⠀⠀⣀⣀⠀⠀⠀⠀⠀⠀⠀⣀⣀⠀⠀⠀⠀⢹⡀⠀⡼⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⢦⡼⠀⠀⠀⢠⣿⣟≱⢀⠀⠀⠀⠀⠀⠀⣾⠉⢹⣿⡆⠀⠀⠈⠈⣇⠞⠁⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢧⠀⠀⣴⣻⢿⣽⣿⠿⠁⣄⠀⣠⠀⠻⣿⣿⣽⡟⣦⠀⠀⢸⠋⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⢆⠀⠈⠃⠛⠃⠀⠀⠀⠈⠉⠁⠀⠀⠀⠈⠓⠙⠁⠀⣠⠋⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢈⣷⣦⣄⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣀⣠⣤⣤⣴⣾⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢿⣿⣻⡿⣿⢿⡿⣿⢿⡿⣿⢿⡿⣿⢿⡿⣿⢿⣟⣿⣿⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣰⠋⠉⠛⠿⠿⣯⣿⣟⣯⣿⣷⣿⣯⣿⣽⣿⣞⠋⠉⢷⡀⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢠⠇⠀⠀⠀⠀⠀⠀⠀⠀⣰⣤⡀⠀⠌⣿⡿⣯⣿⡆⠀⠊⢣⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢸⠀⠀⠀⠀⠀⠀⠀⠀⠀⠻⠿⠃⠀⠀⣿⣿⣻⢾⣿⠀⢸⢸⡄⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠘⣆⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⣤⣦⡀⠀⠆⣿⣿⡽⣟⣿⠀⠄⡼⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠙⠦⣐⠀⠀⠀⠀⠀⠀⠀⠀⠻⠟⠃⠀⢂⠻⠿⠽⠟⠁⣀⠜⠁⠀⠀⠀⠀⠀⠀⠀⠀
⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠙⠒⠮⠤⢤⣄⣀⣀⣀⣀⣀⣀⣀⣀⣤⠤⠴⠖⠊⠁⠀⠀⠀⠀⠀⠀⠀⠀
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
      -- ==========================================================
      -- LEFT PANE (pane = 1): Header + Keymaps
      -- ==========================================================
      {
        pane = 1,
        section = "header",
        padding = { 1, 0 }, -- { bottom, top }: 1 blank line below snowman
      },
      {
        pane = 1,
        section = "keys",
        gap = 1,            -- even spacing across all keys including the first
        indent = 3,         -- aligns keys neatly under the snowman
        padding = { 2, 0 }, -- { bottom, top }: avoids double-stacking with header
      },
      {
        pane = 1,
        section = "loadtime",
        padding = { 1, 0 },
      },

      -- ==========================================================
      -- RIGHT PANE (pane = 2): Git Status
      -- ==========================================================
      {
        pane = 2,
        icon = icon.text .. " ",
        title = "Git Status",
        section = "terminal",
        enabled = function()
          return require("snacks").git.get_root() ~= nil
        end,
        cmd = "git status --short --branch --renames",
        height = 16,
        padding = { 2, 2 },
        ttl = 5 * 60,
        indent = 2,
      },
    },
  },
}
