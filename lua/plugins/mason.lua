return {
  "mason-org/mason.nvim",
  build = ":MasonUpdate",
  opts = {},
  config = function(_, opts)
    require("mason").setup(opts)

    local ensure_installed = {
      "lua-language-server",
      "typescript-language-server",
      "pyright",
      "clangd",
      "gopls",
      "rust-analyzer",
      "json-lsp",
      "yaml-language-server",
      "stylua",
      "prettier",
      "black",
      "clang-format",
      "gofmt",
      "eslint_d",
      "pylint",
    }

    local mr = require("mason-registry")
    local function install_missing()
      for _, name in ipairs(ensure_installed) do
        local ok, pkg = pcall(mr.get_package, name)
        if ok and not pkg:is_installed() then
          pkg:install()
        end
      end
    end

    if mr.refresh then
      mr.refresh(install_missing)
    else
      install_missing()
    end
  end,
}
