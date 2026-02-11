local mason_lspconfig = require("mason-lspconfig")
require("mason").setup()
local servers = mason_lspconfig.get_installed_servers()
print(vim.inspect(servers))
