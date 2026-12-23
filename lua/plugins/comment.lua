-- Comment.nvim: gcc = toggle line, gc = toggle (operator/visual), gb = blockwise
vim.pack.add({ "https://github.com/numToStr/Comment.nvim" })

-- A few filetypes ship no commentstring at all (tsx, json, ...) — without a
-- fallback gcc would silently do nothing there.
local cs_fallback = {
  tsx = "// %s",
  json = "// %s",
  jsonc = "// %s",
  csv = "# %s",
  text = "# %s",
}

require("Comment").setup({
  -- Comment's own commentstring resolution (Comment/ft.lua) does
  -- `pcall(vim.treesitter.get_parser, ...)` and then indexes the result
  -- without a nil check. On Neovim 0.12 get_parser returns nil (no error)
  -- when a buffer's parser isn't installed, so ft.calculate crashes and its
  -- internal error handler swallows the whole thing — gcc just does nothing
  -- (go/sql/ruby/php, i.e. anything outside our 24-parser set). pre_hook can
  -- return the commentstring to use, so we cover both broken paths here.
  pre_hook = function(ctx)
    local cs = vim.bo.commentstring
    if cs == "" then
      return cs_fallback[vim.bo.filetype] or "// %s"
    end
    local okp, parser = pcall(vim.treesitter.get_parser, 0)
    if okp and parser == nil then
      -- Same thing ft.calculate would return on its "no parser" branch:
      -- Comment's bundled ft table first (php -> //, ruby -> #, ...), then
      -- the buffer's native commentstring.
      local F = require("Comment.ft")
      return F.get(vim.bo.filetype, ctx.ctype) or cs
    end
  end,
})
