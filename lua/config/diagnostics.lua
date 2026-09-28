local severity = vim.diagnostic.severity

vim.diagnostic.config({
  severity_sort = true,
  update_in_insert = false,
  underline = true,
  virtual_text = {
    source = "if_many",
    spacing = 2,
  },
  float = {
    border = "rounded",
    source = "if_many",
  },
  signs = {
    text = {
      [severity.ERROR] = "󰅚 ",
      [severity.WARN]  = "󰀪 ",
      [severity.INFO]  = "󰋽 ",
      [severity.HINT]  = "󰌶 ",
    },
  },
})
