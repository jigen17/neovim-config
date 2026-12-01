vim.pack.add({
  -- cobalt2 (needs colorbuddy)
  "https://github.com/tjdevries/colorbuddy.nvim",
  "https://github.com/lalitmee/cobalt2.nvim",

  -- the classics (explicit names, since some repos are called "nvim" / "neovim")
  { src = "https://github.com/catppuccin/nvim",         name = "catppuccin" },
  { src = "https://github.com/rose-pine/neovim",        name = "rose-pine" },
  "https://github.com/folke/tokyonight.nvim",
  "https://github.com/rebelot/kanagawa.nvim",
  "https://github.com/ellisonleao/gruvbox.nvim",
  "https://github.com/EdenEast/nightfox.nvim",
  "https://github.com/Mofiqul/dracula.nvim",
  "https://github.com/navarasu/onedark.nvim",
  "https://github.com/sainnhe/everforest",
  "https://github.com/projekt0n/github-nvim-theme",
  "https://github.com/shaunsingh/nord.nvim",
  "https://github.com/sainnhe/sonokai",
  "https://github.com/olimorris/onedarkpro.nvim",
  "https://github.com/AlexvZyl/nordic.nvim",
})

-- remember the last colorscheme you picked
local state = vim.fn.stdpath("data") .. "/colorscheme.txt"

vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function(args)
    pcall(vim.fn.writefile, { args.match }, state)
  end,
})

local saved = "tokyonight"
if vim.uv.fs_stat(state) then
  saved = vim.fn.readfile(state)[1] or saved
end

if not pcall(vim.cmd.colorscheme, saved) then
  pcall(vim.cmd.colorscheme, "habamax") -- built-in fallback
end

-- alias to the snacks colorscheme picker (see <leader>th), native fallback otherwise
vim.keymap.set("n", "<leader>fc", function()
	local ok, snacks = pcall(require, "snacks")
	if ok and snacks.picker and snacks.picker.colorschemes then
		snacks.picker.colorschemes({ layout = "ivy" })
		return
	end
	vim.ui.select(vim.fn.getcompletion("", "color"), { prompt = "Colorscheme" }, function(choice)
		if choice then
			pcall(vim.cmd.colorscheme, choice)
		end
	end)
end, { desc = "Colorschemes" })
