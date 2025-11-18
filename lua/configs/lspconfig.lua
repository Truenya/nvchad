local servers = { "gopls", "pylsp", "vacuum" }
local nvlsp = require "nvchad.configs.lspconfig"
for _, name in ipairs(servers) do
	vim.lsp.config(name, {
		on_attach    = nvlsp.on_attach,
		on_init      = nvlsp.on_init,
		capabilities = nvlsp.capabilities,
	})
	vim.lsp.enable(name)
end
