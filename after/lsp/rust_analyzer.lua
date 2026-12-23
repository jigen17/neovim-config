-- Build scripts and proc macros run code, so they're gated by core/trust.lua
return {
  cmd = { "rust-analyzer" },
  filetypes = { "rust" },
  root_markers = { "Cargo.toml", "rust-project.json" },
  before_init = function(params, config)
    local ra = config.settings["rust-analyzer"]
    if not require("core.trust").is_trusted(config.root_dir) then
      ra.checkOnSave = false
      ra.procMacro.enable = false
      ra.cargo.buildScripts.enable = false
    end
    params.initializationOptions = ra
  end,
  settings = {
    ["rust-analyzer"] = {
      checkOnSave = true,
      check = { command = "clippy" },
      procMacro = { enable = true },
      cargo = { features = "all", buildScripts = { enable = true } },
      lens = { enable = true, debug = { enable = true } },
      inlayHints = {
        bindingModeHints = { enable = true },
        chainingHints = { enable = true },
        closureCaptureHints = { enable = true },
        closingBraceHints = { enable = true, minLines = 30 },
        closureReturnTypeHints = { enable = "always" },
        parameterHints = { enable = true },
        typeHints = { enable = true },
        implicitDrops = { enable = true },
      },
    },
  },
}
