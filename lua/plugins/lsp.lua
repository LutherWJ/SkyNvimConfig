return {
	{
		"neovim/nvim-lspconfig",
		dependencies = {
			"williamboman/mason.nvim",
			"williamboman/mason-lspconfig.nvim",
		},
		config = function()
			-- 1. Setup Mason
			require("mason").setup()
			local mason_lspconfig = require("mason-lspconfig")

			-- Configure diagnostics
			vim.diagnostic.config({
				underline = true,
				virtual_text = {
					prefix = "●",
					spacing = 4,
				},
				signs = true,
				update_in_insert = false,
				severity_sort = true,
				float = {
					border = "rounded",
					source = "always",
				},
			})

			-- Define diagnostic signs
			local signs = { Error = "󰅚 ", Warn = "󰀪 ", Hint = "󰌶 ", Info = "󰋽 " }
			for type, icon in pairs(signs) do
				local hl = "DiagnosticSign" .. type
				vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = hl })
			end

			mason_lspconfig.setup({
				ensure_installed = {
					"lua_ls",
					"ts_ls",
					"vue_ls",
					"gopls",
				},
				automatic_enable = false,
			})

			-- 2. Define common keymaps (LspAttach)
			local capabilities = require("cmp_nvim_lsp").default_capabilities()

			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("UserLspConfig", {}),
				callback = function(ev)
					vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to Definition", buffer = ev.buf })
					vim.keymap.set("n", "gD", vim.lsp.buf.declaration, { desc = "Go to Declaration", buffer = ev.buf })
					vim.keymap.set("n", "gr", vim.lsp.buf.references, { desc = "Go to References", buffer = ev.buf })
					vim.keymap.set(
						"n",
						"gi",
						vim.lsp.buf.implementation,
						{ desc = "Go to Implementation", buffer = ev.buf }
					)
					vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "Hover Documentation", buffer = ev.buf })
					vim.keymap.set(
						"n",
						"<C-k>",
						vim.lsp.buf.signature_help,
						{ desc = "Signature Documentation", buffer = ev.buf }
					)
					vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Rename", buffer = ev.buf })
					vim.keymap.set(
						{ "n", "v" },
						"<leader>ca",
						vim.lsp.buf.code_action,
						{ desc = "Code Action", buffer = ev.buf }
					)
					vim.keymap.set("n", "<leader>gf", function()
						vim.lsp.buf.format({ async = true })
					end, { desc = "Format File", buffer = ev.buf })
				end,
			})

			-- 3. Configure servers
			local server_mapping = {
				["vue_ls"] = "volar",
			}
			local ignored_servers = {
				["stylua"] = true,
				["prettierd"] = true,
				["isort"] = true,
				["black"] = true,
			}

			for _, server_name in ipairs(mason_lspconfig.get_installed_servers()) do
				if not ignored_servers[server_name] then
					local config_name = server_mapping[server_name] or server_name
					local config = { capabilities = capabilities }

					if config_name == "lua_ls" then
						config.settings = {
							Lua = {
								diagnostics = {
									globals = { "vim" },
								},
							},
						}
					elseif config_name == "ts_ls" then
						config.filetypes = { "javascript", "typescript", "vue" }
						config.init_options = {
							plugins = {
								{
									name = "@vue/typescript-plugin",
									location = "/home/luther/.local/share/nvim/mason/packages/vue-language-server/node_modules/@vue/language-server/node_modules/@vue/typescript-plugin",
									languages = { "javascript", "typescript", "vue" },
								},
							},
						}
					elseif config_name == "volar" then
						config.init_options = {
							typescript = {
								tsdk = "/home/luther/.local/share/nvim/mason/packages/typescript-language-server/node_modules/typescript/lib",
							},
						}
					end

					-- Use vim.lsp.config (Neovim 0.11+ API)
					vim.lsp.config(config_name, config)
					vim.lsp.enable(config_name)
				end
			end
		end,
	},
}
