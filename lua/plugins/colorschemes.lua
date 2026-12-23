vim.pack.add({
  -- cobalt2 (needs colorbuddy)
  "https://github.com/tjdevries/colorbuddy.nvim",
  "https://github.com/lalitmee/cobalt2.nvim",

  -- the classics (explicit names, since some repos are called "nvim" / "neovim")
  { src = "https://github.com/catppuccin/nvim",  name = "catppuccin" },
  { src = "https://github.com/rose-pine/neovim", name = "rose-pine" },
  "https://github.com/folke/tokyonight.nvim",
  "https://github.com/rebelot/kanagawa.nvim",
  "https://github.com/ellisonleao/gruvbox.nvim",
  "https://github.com/EdenEast/nightfox.nvim",
  "https://github.com/Mofiqul/dracula.nvim",
  "https://github.com/navarasu/onedark.nvim",
  "https://github.com/sainnhe/everforest",
  "https://github.com/shaunsingh/nord.nvim",
  "https://github.com/sainnhe/sonokai",
  "https://github.com/shaunsingh/solarized.nvim"
})

--------------------------------------------------------------------
-- Theme engine
--
--  * persists the last scheme
--  * restores it on startup, setting 'background' first
--  * <leader>tb toggles the dark/light side of the *same* theme
--
-- Two gotchas this exists for:
--  1. Neovim does not re-source a colorscheme when 'background' changes, so
--     flipping the option alone leaves the old palette in place.
--  2. Some themes read 'background' once at module load (tokyonight), others
--     ignore it entirely and ship light as a separate scheme (onedarkpro).
--------------------------------------------------------------------

local state = vim.fn.stdpath("data") .. "/colorscheme.txt"

-- dark scheme -> its light counterpart. Themes that follow 'background'
-- themselves map to themselves. Extend this freely.
local light_variant = {
  onedark = "onelight",
  tokyonight = "tokyonight", -- day/night styles follow 'background'
  catppuccin = "catppuccin-latte",
  ["rose-pine"] = "rose-pine-dawn",
  kanagawa = "kanagawa-lotus",
  nightfox = "dayfox",
  gruvbox = "gruvbox",
  everforest = "everforest",
  nordic = "nordic",
}

-- variant name -> base name used to look up a light/dark counterpart
local variant_base = {
  ["tokyonight-moon"] = "tokyonight",
  ["tokyonight-night"] = "tokyonight",
  ["tokyonight-storm"] = "tokyonight",
  ["tokyonight-day"] = "tokyonight",
  ["catppuccin-mocha"] = "catppuccin",
  ["catppuccin-macchiato"] = "catppuccin",
  ["catppuccin-frappe"] = "catppuccin",
  ["catppuccin-latte"] = "catppuccin",
  ["rose-pine-main"] = "rose-pine",
  ["rose-pine-moon"] = "rose-pine",
  ["rose-pine-dawn"] = "rose-pine",
  ["kanagawa-wave"] = "kanagawa",
  ["kanagawa-dragon"] = "kanagawa",
  ["kanagawa-lotus"] = "kanagawa",
}

-- light scheme -> dark counterpart (inverse of the pair table)
local dark_variant = {}
for dark, light in pairs(light_variant) do
  if light ~= dark and dark_variant[light] == nil then
    dark_variant[light] = dark
  end
end

local function normal_bg()
  return vim.api.nvim_get_hl(0, { name = "Normal" }).bg
end

---@param name string
---@return string
local function base(name)
  return variant_base[name] or name
end

---Which background a scheme name *implies*. Returns nil for themes that adapt
---to 'background' themselves, where we must not override the user's setting.
---@param name string
---@return "light"|"dark"|nil
local function implied_background(name)
  if dark_variant[name] then
    return "light"
  end
  local light = light_variant[name]
  if light and light ~= name then
    return "dark"
  end
  if light == name then
    return nil -- background-driven theme
  end
  if
      name:find("light", 1, true) ~= nil
      or name:match("day$") ~= nil
      or name:match("dawn$") ~= nil
      or name:match("latte$") ~= nil
      or name:match("lotus$") ~= nil
  then
    return "light"
  end
  return nil
end

---@param name string
local function save(name)
  vim.g.user_colorscheme = base(name)
  pcall(vim.fn.writefile, { name }, state)
end

---Re-source a colorscheme, clearing its cached Lua modules so a theme that
---read 'background' at load time picks up the new value.
---@param name string
local function reload(name)
  local pat = "^" .. vim.pesc(name) .. "%."
  for mod in pairs(package.loaded) do
    if mod == name or mod:match(pat) then
      package.loaded[mod] = nil
    end
  end
  return pcall(vim.cmd.colorscheme, name)
end

---Load the persisted scheme, setting 'background' first so background-aware
---themes pick the right palette.
---@param fallback string
local function load_saved(fallback)
  local name = fallback
  if vim.uv.fs_stat(state) then
    name = vim.fn.readfile(state)[1] or name
  end
  local implied = implied_background(name)
  if implied then
    vim.o.background = implied
  end
  if not pcall(vim.cmd.colorscheme, name) then
    pcall(vim.cmd.colorscheme, "habamax")
    name = vim.g.colors_name or "habamax"
  end
  save(name)
end

---Toggle between the dark and light side of the current theme.
local function toggle()
  local current = vim.g.user_colorscheme or vim.g.colors_name
  if not current then
    return
  end
  local b = base(current)
  local before = normal_bg()
  local to_light = vim.o.background ~= "light"
  local target

  vim.o.background = to_light and "light" or "dark"
  if to_light then
    vim.g.bg_pair_dark = b
    target = light_variant[b] or b
  else
    target = vim.g.bg_pair_dark or dark_variant[b] or b
  end

  reload(target)
  -- persist what actually got applied (e.g. tokyonight-day, onelight)
  save(vim.g.colors_name or target)

  if normal_bg() == before then
    vim.notify(
      ("`%s` has no light/dark counterpart; pick a themed pair with <leader>th"):format(target),
      vim.log.levels.WARN
    )
  end
end

-- keep 'background' and the saved scheme in sync even when a scheme is applied
-- from somewhere else (e.g. the snacks <leader>th picker)
vim.api.nvim_create_autocmd("ColorScheme", {
  callback = function(args)
    vim.g.color_scheme = args.match
    save(args.match)
    local implied = implied_background(args.match)
    if implied then
      vim.o.background = implied
    end
  end,
})

load_saved("tokyonight")

--------------------------------------------------------------------
-- Keymaps
--------------------------------------------------------------------

vim.keymap.set("n", "<leader>tb", toggle, { desc = "Toggle background theme" })

-- Colorscheme picker lives in plugins/snacks.lua as <leader>th
