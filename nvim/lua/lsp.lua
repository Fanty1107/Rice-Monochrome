-- ~/.config/nvim-new/lua/lsp.lua
vim.lsp.enable({
  "clangd",
  "rust-analyzer",
  "zls",
  "ols",
})
vim.diagnostic.config({ virtual_text = true })
