vim.pack.add({
  "https://github.com/stevearc/conform.nvim",
})

local conform = require("conform")

conform.setup({
  formatters_by_ft = {
    -- Systems & compiled languages
    c = { "clang-format" },
    cpp = { "clang-format" },
    rust = { "rustfmt" },
    go = { "goimports", "gofmt", stop_after_first = true }, --
    zig = { "zigfmt" },

    -- Scripting, dynamic & JVM languages
    lua = { "stylua" }, --
    python = { "ruff_format", "black", stop_after_first = true }, --
    sh = { "shfmt" },
    bash = { "shfmt" },
    zsh = { "shfmt" },
    fish = { "fish_indent" },
    ruby = { "rubocop" },
    php = { "pretty-php", "php_cs_fixer", stop_after_first = true },
    java = { "google-java-format" },
    kotlin = { "ktlint" },
    cs = { "csharpier" },
    swift = { "swiftformat" },

    -- Web, frontend & markup
    javascript = { "biome", "prettierd", "prettier", stop_after_first = true },
    typescript = { "biome", "prettierd", "prettier", stop_after_first = true },
    javascriptreact = { "biome", "prettierd", "prettier", stop_after_first = true },
    typescriptreact = { "biome", "prettierd", "prettier", stop_after_first = true },
    vue = { "prettierd", "prettier", stop_after_first = true },
    svelte = { "prettierd", "prettier", stop_after_first = true },
    html = { "prettierd", "prettier", stop_after_first = true },
    css = { "prettierd", "prettier", stop_after_first = true },
    scss = { "prettierd", "prettier", stop_after_first = true },
    less = { "prettierd", "prettier", stop_after_first = true },
    json = { "prettierd", "prettier", stop_after_first = true },
    jsonc = { "prettierd", "prettier", stop_after_first = true },
    yaml = { "prettierd", "prettier", stop_after_first = true },
    markdown = { "prettierd", "prettier", stop_after_first = true },
    ["markdown.mdx"] = { "prettierd", "prettier", stop_after_first = true },
    graphql = { "prettierd", "prettier", stop_after_first = true },

    -- Config, build & data formats
    toml = { "taplo" },
    sql = { "sqlfluff", "pg_format", stop_after_first = true },
    nix = { "alejandra", "nixfmt", stop_after_first = true },
    terraform = { "terraform_fmt" },
    hcl = { "hcl" },
    dockerfile = { "dockfmt" },
    cmake = { "gersemi" },
    just = { "just" },

    -- Fallback for filetypes without a specific entry above
    ["_"] = { "trim_whitespace" },
  },

  -- Format on save with global/buffer toggle support
  format_on_save = function(bufnr)
    if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
      return
    end
    -- formatter configs can execute code: only auto-run in trusted folders
    if not require("core.trust").is_trusted(vim.api.nvim_buf_get_name(bufnr)) then
      return
    end
    return {
      timeout_ms = 1000,
      lsp_format = "fallback",
    }
  end,

  -- Optional per-formatter tweaks
  formatters = {
    biome = { require_cwd = true }, -- only in projects with a biome config
    shfmt = {
      prepend_args = { "-i", "2", "-ci" },
    },
    stylua = {
      prepend_args = { "--indent-type", "Spaces", "--indent-width", "2" },
    },
  },
})

-- Manual format keymap (works in normal and visual/range mode)
vim.keymap.set({ "n", "v" }, "<leader>cf", function()
  conform.format({
    async = true,
    lsp_format = "fallback",
  })
end, { desc = "Format buffer or selection" })

-- Toggle format-on-save globally (:FormatToggle) or per-buffer (:FormatToggle!)
vim.api.nvim_create_user_command("FormatToggle", function(args)
  if args.bang then
    vim.b.disable_autoformat = not vim.b.disable_autoformat
    local state = vim.b.disable_autoformat and "disabled" or "enabled"
    vim.notify("Autoformat " .. state .. " for current buffer", vim.log.levels.INFO)
  else
    vim.g.disable_autoformat = not vim.g.disable_autoformat
    local state = vim.g.disable_autoformat and "disabled" or "enabled"
    vim.notify("Autoformat " .. state .. " globally", vim.log.levels.INFO)
  end
end, {
  desc = "Toggle conform format-on-save (use ! for buffer only)",
  bang = true,
})
