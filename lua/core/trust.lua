-- Projects under these folders may run their own code (build scripts,
-- proc macros, JS formatter configs). Edit to match where YOUR code lives.
local M = { dirs = {
	"~/projects",
	"~/duospace",
	"~/duotech-coder",
	"~/essentials-starter",
	"~/munchies-mongo",
	"~/munchies-starter",
	"~/polymorpher-gpui",
	"~/ravenshell",
} }

function M.is_trusted(path)
  if not path or path == "" then return false end
  path = vim.fs.normalize(path) .. "/"
  for _, dir in ipairs(M.dirs) do
    if vim.startswith(path, vim.fs.normalize(dir) .. "/") then return true end
  end
  return false
end

return M
