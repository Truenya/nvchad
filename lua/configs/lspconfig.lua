local servers = { "html", "cssls", "gopls", "pyright", "vacuum", "ts_ls", "black", "jsonls" }
local nvlsp = require "nvchad.configs.lspconfig"
for _, name in ipairs(servers) do
  vim.lsp.config(name, {
    on_attach = nvlsp.on_attach,
    on_init = nvlsp.on_init,
    capabilities = nvlsp.capabilities,
  })
  vim.lsp.enable(name)
end

-- Clangd с дополнительными настройками
vim.lsp.config("clangd", {
  on_attach = nvlsp.on_attach,
  on_init = nvlsp.on_init,
  capabilities = nvlsp.capabilities,
  cmd = {
    "clangd",
    "--background-index",
    "--clang-tidy",
    "--header-insertion=iwyu",
    "--completion-style=bundled",
    "--pch-storage=memory",
    "--cross-file-rename",
  },
  filetypes = { "c", "cpp", "objc", "objcpp", "h", "hpp" },
  root_markers = { ".clangd", ".clang-tidy", ".clang-format", "compile_commands.json", ".git" },
})
vim.lsp.enable "clangd"
