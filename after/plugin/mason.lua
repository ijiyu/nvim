require("mason").setup()

-- Mason LSP bridge
require("mason-lspconfig").setup({
  ensure_installed = { "clangd" }, -- install clangd automatically
  automatic_installation = true,
})
