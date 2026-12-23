vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking (copying) text",
  group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
  callback = function(event)
    local map = function(keys, func, desc)
      vim.keymap.set("n", keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
    end

    -- defaults:
    -- https://neovim.io/doc/user/news-0.11.html#_defaults

    map("gl", vim.diagnostic.open_float, "Open Diagnostic Float")
    map("K", vim.lsp.buf.hover, "Hover Documentation")
    map("gs", vim.lsp.buf.signature_help, "Signature Documentation")
    map("gD", vim.lsp.buf.declaration, "Goto Declaration")
    -- <leader>l — LSP actions (buffer-local)
    map("<leader>la", vim.lsp.buf.code_action, "Code Action")
    map("<leader>lr", vim.lsp.buf.rename, "Rename all references")
    map("<leader>lv", function()
      vim.cmd.vsplit()
      vim.lsp.buf.definition()
    end, "Goto Definition in Vertical Split")
  end,
})

-- don't persist undo history for secrets
vim.api.nvim_create_autocmd({ "BufReadPre", "BufNewFile" }, {
  group = vim.api.nvim_create_augroup("secret-files", { clear = true }),
  pattern = { ".env", ".env.*", "*.pem", "*.key", "id_rsa*", "id_ed25519*" },
  callback = function(args)
    vim.bo[args.buf].undofile = false
  end,
})

-- lualine's tabline lists every *listed* buffer, but Neovim happily spawns an
-- empty, nameless buffer whenever one is wiped or created that way (`:enew`,
-- the dashboard's "New File" key, `:bd` replacing the last buffer). Those
-- orphans were showing up as `[No Name]` tabs — e.g. alongside the snacks
-- explorer. Keep nameless normal buffers out of the buffer list; they rejoin
-- as soon as they get a file name (`:w path`, `:file name`, `:saveas`).
local unnamed = vim.api.nvim_create_augroup("unnamed-buffer-hide", { clear = true })

local function hide_if_nameless(buf)
  if vim.bo[buf].buflisted and vim.bo[buf].buftype == "" and vim.api.nvim_buf_get_name(buf) == "" then
    vim.bo[buf].buflisted = false
  end
end

local function show_if_named(buf)
  if not vim.bo[buf].buflisted and vim.bo[buf].buftype == "" and vim.api.nvim_buf_get_name(buf) ~= "" then
    vim.bo[buf].buflisted = true
  end
end

-- new buffers (fires before BufEnter on them) and renames of listed buffers
vim.api.nvim_create_autocmd("BufAdd", {
  group = unnamed,
  callback = function(args)
    hide_if_nameless(args.buf)
  end,
})

-- safety net: any nameless buffer we land on (startup buffer, odd flows)
vim.api.nvim_create_autocmd("BufEnter", {
  group = unnamed,
  callback = function(args)
    hide_if_nameless(args.buf)
  end,
})

-- back into the tabline once they earn a name
vim.api.nvim_create_autocmd({ "BufFilePost", "BufWritePost" }, {
  group = unnamed,
  callback = function(args)
    show_if_named(args.buf)
  end,
})
