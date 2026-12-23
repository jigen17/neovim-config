require("core.options")

-- On a headless remote server there is no UI to answer the "These plugins
-- will be installed" prompt, so auto-confirm there. Locally we keep the prompt.
-- if vim.fn.has("win32") == 0 and vim.pack ~= nil then
--   local pack_add = vim.pack.add
--   vim.pack.add = function(specs, opts)
--     opts = opts or {}
--     if opts.confirm == nil then
--       opts.confirm = false
--     end
--     return pack_add(specs, opts)
--   end
-- end
--
-- -- Plugins must be loaded before core.lsp: `vim.pack.add()` puts plugins such as
-- -- mason.nvim on the runtimepath, and core.lsp requires them.
-- -- Clock for the dashboard's "plugins in Xms" line: stamped at VimEnter, i.e.
-- -- everything startup actually waited on (config + all eager plugins). Work
-- -- pushed to vim.schedule runs after this and is deliberately not counted.
-- vim.g.plugins_start = vim.uv.hrtime()
-- vim.api.nvim_create_autocmd("VimEnter", {
--   once = true,
--   callback = function()
--     if vim.g.plugins_start then
--       vim.g.plugins_ms = (vim.uv.hrtime() - vim.g.plugins_start) / 1e6
--     end
--   end,
-- })
require("plugins")
require("core.autocmds")
require("core.keymaps")
require("core.lsp")
