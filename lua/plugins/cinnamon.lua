return {
  "declancm/cinnamon.nvim",
  event = "VeryLazy",
  config = function()
    require("cinnamon").setup({
      options = {
        max_delta = { line = 60, time = 80 },
        delay = 10,
        mode = "cursor",
      },
      custom_keymaps = {
        { "<C-d>", "<C-d>" },
        { "<C-u>", "<C-u>" },
        { "<C-f>", "<C-f>" },
        { "<C-b>", "<C-b>" },
      },
    })
  end,
}
