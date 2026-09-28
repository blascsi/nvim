return {
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      workspace = { checkThirdParty = false },
      diagnostics = { globals = { "vim", "Snacks" } },
      hint = { enable = true },
      telemetry = { enable = false },
    },
  },
}
