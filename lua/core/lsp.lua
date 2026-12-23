-- mason is optional: never let a missing plugin abort the whole config. It is
-- also kept off the critical path: its registry modules alone cost ~960ms on a
-- cold cache, and the servers it manages are already installed (see the PATH
-- note in core/options.lua, which is what lets LSP clients spawn before this
-- runs). vim.schedule runs it right after the first screen, so neither startup
-- nor the first keypress is ever delayed by it.
vim.schedule(function()
  local mason_ok, mason = pcall(require, "mason")
  if mason_ok then
    mason.setup()
  else
    vim.notify("mason.nvim not found; LSP servers must already be on PATH", vim.log.levels.WARN)
  end

  -- Installs any missing LSP servers after startup (and re-enables installed ones).
  local mason_lspconfig_ok, mason_lspconfig = pcall(require, "mason-lspconfig")
  if mason_lspconfig_ok then
    mason_lspconfig.setup({
      automatic_enable = false, -- vim.lsp.enable below handles it
      ensure_installed = { "lua_ls", "rust_analyzer", "clangd", "ts_ls" },
    })
  end
end)

vim.lsp.enable({
  "lua_ls",
  "rust_analyzer",
  "clangd",
  "ts_ls",
})

vim.diagnostic.config({
  virtual_lines = true,
  -- virtual_text = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
  float = {
    source = true,
  },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "󰅚 ",
      [vim.diagnostic.severity.WARN] = "󰀪 ",
      [vim.diagnostic.severity.INFO] = "󰋽 ",
      [vim.diagnostic.severity.HINT] = "󰌶 ",
    },
    numhl = {
      [vim.diagnostic.severity.ERROR] = "ErrorMsg",
      [vim.diagnostic.severity.WARN] = "WarningMsg",
    },
  },
})
