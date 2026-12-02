local map = vim.keymap.set
local base_opts = { noremap = true, silent = true }

-- Merge base options with per-keymap options (such as `desc`)
local function opts(extra)
  return vim.tbl_extend("force", base_opts, extra or {})
end

-- Return valid, listed buffers in buffer-list order
local function get_listed_buffers()
  local bufs = {}
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.bo[buf].buflisted and vim.api.nvim_buf_is_valid(buf) then
      table.insert(bufs, buf)
    end
  end
  return bufs
end

-- Close a list of buffer handles safely without touching protected buffers
local function close_buffers(targets, force)
  for _, buf in ipairs(targets) do
    if vim.api.nvim_buf_is_valid(buf) then
      pcall(vim.api.nvim_buf_delete, buf, { force = force or false })
    end
  end
end

-- Delete the current buffer and switch to an adjacent listed buffer
local function delete_current_buffer(force)
  local current = vim.api.nvim_get_current_buf()
  local bufs = get_listed_buffers()

  if #bufs <= 1 then
    vim.cmd("enew")
    if current ~= vim.api.nvim_get_current_buf() then
      close_buffers({ current }, force)
    end
    return
  end

  local idx
  for i, b in ipairs(bufs) do
    if b == current then
      idx = i
      break
    end
  end

  local target = (idx and idx < #bufs) and bufs[idx + 1] or bufs[math.max((idx or 2) - 1, 1)]
  if target and target ~= current then
    vim.api.nvim_set_current_buf(target)
  end
  close_buffers({ current }, force)
end

-- Close buffers relative to the current one: "left", "right", or "others"
local function close_relative_buffers(direction, force)
  local current = vim.api.nvim_get_current_buf()
  local bufs = get_listed_buffers()
  local targets = {}
  local seen_current = false

  for _, b in ipairs(bufs) do
    if b == current then
      seen_current = true
    elseif direction == "left" and not seen_current then
      table.insert(targets, b)
    elseif direction == "right" and seen_current then
      table.insert(targets, b)
    elseif direction == "others" then
      table.insert(targets, b)
    end
  end

  close_buffers(targets, force)
end

local function toggle_inlay_hints()
  local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = 0 })
  vim.lsp.inlay_hint.enable(not enabled, { bufnr = 0 })
end

local function toggle_background()
  vim.o.background = vim.o.background == "dark" and "light" or "dark"
end

local function toggle_wrap()
  vim.wo.wrap = not vim.wo.wrap
end

local function toggle_relativenumber()
  vim.wo.relativenumber = not vim.wo.relativenumber
end

local function toggle_diagnostics()
  local enabled = vim.diagnostic.is_enabled()
  vim.diagnostic.enable(not enabled)
end

-- General & file operations
map("n", "<Esc>", "<cmd>nohlsearch<CR>", opts({ desc = "Clear search highlight" }))
map("n", "<C-s>", "<cmd>write<CR>", opts({ desc = "Save file" }))
map("i", "<C-s>", "<cmd>write<CR><Esc>", opts({ desc = "Save file and return to normal mode" }))
map("n", "<leader>wS", "<cmd>wall<CR>", opts({ desc = "Save all modified buffers" }))
map("n", "<leader>q", "<cmd>quit<CR>", opts({ desc = "Quit current window" }))
map("n", "<leader>Q", "<cmd>qa!<CR>", opts({ desc = "Quit Neovim without saving" }))

-- Window navigation & resizing
map("n", "<C-h>", "<C-w>h", opts({ desc = "Move to left window" }))
map("n", "<C-j>", "<C-w>j", opts({ desc = "Move to lower window" }))
map("n", "<C-k>", "<C-w>k", opts({ desc = "Move to upper window" }))
map("n", "<C-l>", "<C-w>l", opts({ desc = "Move to right window" }))

map("n", "<C-Up>", "<cmd>resize +2<CR>", opts({ desc = "Increase window height" }))
map("n", "<C-Down>", "<cmd>resize -2<CR>", opts({ desc = "Decrease window height" }))
map("n", "<C-Left>", "<cmd>vertical resize -2<CR>", opts({ desc = "Decrease window width" }))
map("n", "<C-Right>", "<cmd>vertical resize +2<CR>", opts({ desc = "Increase window width" }))
map("n", "<leader>w=", "<C-w>=", opts({ desc = "Equalize window sizes" }))

-- Window splitting
map("n", "<leader>wv", "<cmd>vsplit<CR>", opts({ desc = "Split window vertically" }))
map("n", "<leader>wh", "<cmd>split<CR>", opts({ desc = "Split window horizontally" }))
map("n", "<leader>wd", "<cmd>close<CR>", opts({ desc = "Close current window" }))
map("n", "<leader>wo", "<cmd>only<CR>", opts({ desc = "Close all other windows" }))
map("n", "<leader>wnh", "<cmd>new<CR>", opts({ desc = "New empty horizontal window" }))
map("n", "<leader>wnv", "<cmd>vnew<CR>", opts({ desc = "New empty vertical window" }))

-- Buffer navigation & cleanup
for i = 1, 9 do
  map("n", "<leader>b" .. i, function()
    local bufs = get_listed_buffers()
    if bufs[i] then
      vim.api.nvim_set_current_buf(bufs[i])
    else
      vim.notify("No buffer at index " .. i, vim.log.levels.WARN)
    end
  end, opts({ desc = "Go to buffer " .. i }))
end

map("n", "<leader>bd", function() delete_current_buffer(false) end, opts({ desc = "Delete current buffer" }))
map("n", "<leader>bD", function() delete_current_buffer(true) end, opts({ desc = "Force delete current buffer" }))
map("n", "<leader>bdl", function() close_relative_buffers("left", false) end, opts({ desc = "Close buffers to the left" }))
map("n", "<leader>bdr", function() close_relative_buffers("right", false) end, opts({ desc = "Close buffers to the right" }))
map("n", "<leader>bdo", function() close_relative_buffers("others", false) end, opts({ desc = "Close all other buffers" }))
map("n", "<leader>bp", "<cmd>bprevious<CR>", opts({ desc = "Previous buffer" }))
map("n", "<leader>bn", "<cmd>bnext<CR>", opts({ desc = "Next buffer" }))
map("n", "<leader>bnn", "<cmd>enew<CR>", opts({ desc = "New empty buffer" }))
map("n", "<leader>bsv", "<cmd>vsplit | bnext<CR>", opts({ desc = "Open next buffer in vertical split" }))
map("n", "<leader>bsh", "<cmd>split | bnext<CR>", opts({ desc = "Open next buffer in horizontal split" }))

-- Editing, indentation & line movement
map("v", "<", "<gv", opts({ desc = "Indent left and reselect" }))
map("v", ">", ">gv", opts({ desc = "Indent right and reselect" }))
map("n", "<leader>a", "ggVG", opts({ desc = "Select entire buffer" }))

map("n", "<A-j>", "<cmd>m .+1<CR>==", opts({ desc = "Move line down" }))
map("n", "<A-k>", "<cmd>m .-2<CR>==", opts({ desc = "Move line up" }))
map("v", "<A-j>", ":m '>+1<CR>gv=gv", opts({ desc = "Move selection down" }))
map("v", "<A-k>", ":m '<-2<CR>gv=gv", opts({ desc = "Move selection up" }))

map("n", "<leader>d", "<cmd>t .<CR>", opts({ desc = "Duplicate line" }))
map("v", "<leader>d", ":t '>+1<CR>", opts({ desc = "Duplicate selection" }))

map("n", "<leader>x", '"_dd', opts({ desc = "Delete line without yanking" }))
map("v", "<leader>x", '"_d', opts({ desc = "Delete selection without yanking" }))
map("n", "<leader>p", '"+p', opts({ desc = "Paste from system clipboard after cursor" }))
map("n", "<leader>P", '"+P', opts({ desc = "Paste from system clipboard before cursor" }))
map({ "n", "v" }, "<leader>y", '"+y', opts({ desc = "Yank to system clipboard" }))

-- Quick toggles & diagnostics
map("n", "<leader>i", toggle_inlay_hints, opts({ desc = "Toggle inlay hints" }))
map("n", "<leader>tb", toggle_background, opts({ desc = "Toggle background theme" }))
map("n", "<leader>tw", toggle_wrap, opts({ desc = "Toggle line wrap" }))
map("n", "<leader>tr", toggle_relativenumber, opts({ desc = "Toggle relative line numbers" }))
map("n", "<leader>td", toggle_diagnostics, opts({ desc = "Toggle diagnostics" }))

map("n", "[d", vim.diagnostic.goto_prev, opts({ desc = "Previous diagnostic" }))
map("n", "]d", vim.diagnostic.goto_next, opts({ desc = "Next diagnostic" }))
--map("n", "<leader>e", vim.diagnostic.open_float, opts({ desc = "Show line diagnostic float" }))
