vim.loader.enable() -- cache compiled Lua for faster startup

-- On a headless remote server there is no UI to answer the "These plugins
-- will be installed" prompt, so auto-confirm there. Locally we keep the prompt.
if vim.fn.has("win32") == 0 and vim.pack ~= nil then
  local pack_add = vim.pack.add
  vim.pack.add = function(specs, opts)
    opts = opts or {}
    if opts.confirm == nil then
      opts.confirm = false
    end
    return pack_add(specs, opts)
  end
end

require("core.options")

-- startup timer for the dashboard: stamped at VimEnter, i.e. everything
-- startup actually waited on (config + all eager plugins)
vim.g.plugins_start = vim.uv.hrtime()
vim.api.nvim_create_autocmd("VimEnter", {
  once = true,
  callback = function()
    if vim.g.plugins_start then
      vim.g.plugins_ms = (vim.uv.hrtime() - vim.g.plugins_start) / 1e6
    end
  end,
})

require("plugins")
require("core.autocmds")
require("core.keymaps")
require("core.lsp")
