local dir = vim.fn.stdpath("config") .. "/lua/plugins"

for name, kind in vim.fs.dir(dir) do
  if kind == "file" and name ~= "init.lua" and name:match("%.lua$") then
    require("plugins." .. vim.fn.fnamemodify(name, ":r"))
  end
end