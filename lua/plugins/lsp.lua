return {
	-- LSP Configuration
	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPost", "BufNewFile" },
		dependencies = {
			"mason.nvim",
			"mason-lspconfig.nvim",
		},
		config = function()
			-- Diagnostic signs
			local signs = {
				Error = "􀙦",
				Warn = "􀑋",
				Hint = "􀟆",
				Info = "􀀀",
        Empty = "",
			}
			for type, icon in pairs(signs) do
				local hl = "DiagnosticSign" .. type
				vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = hl })
			end

			-- Diagnostic config
			vim.diagnostic.config({
				virtual_text = {
					spacing = 4,
					prefix = function(diagnostic)
						local icons = {
							[vim.diagnostic.severity.ERROR] = signs.Empty,
							[vim.diagnostic.severity.WARN] = signs.Empty,
							[vim.diagnostic.severity.HINT] = signs.Empty,
							[vim.diagnostic.severity.INFO] = signs.Empty,
						}
						return icons[diagnostic.severity] or "●"
					end,
				},
				signs = {
					text = {
						[vim.diagnostic.severity.ERROR] = signs.Error,
						[vim.diagnostic.severity.WARN] = signs.Warn,
						[vim.diagnostic.severity.HINT] = signs.Empty,
						[vim.diagnostic.severity.INFO] = signs.Empty,
					},
				},
				underline = true,
				update_in_insert = false,
				severity_sort = true,
				float = {
					border = "rounded",
					source = true,
					header = "",
					prefix = "",
				},
			})

			-- LSP keymaps
			vim.api.nvim_create_autocmd("LspAttach", {
				callback = function(event)
					local map = function(keys, func, desc)
						vim.keymap.set("n", keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
					end

					map("gd", vim.lsp.buf.definition, "Go to definition")
					map("gD", vim.lsp.buf.declaration, "Go to declaration")
					map("gr", vim.lsp.buf.references, "Go to references")
					map("gI", vim.lsp.buf.implementation, "Go to implementation")
					map("gy", vim.lsp.buf.type_definition, "Go to type definition")
					map("K", vim.lsp.buf.hover, "Hover documentation")
					map("<leader>ca", vim.lsp.buf.code_action, "Code action")
					map("<leader>cr", vim.lsp.buf.rename, "Rename")
					map("<leader>cd", vim.diagnostic.open_float, "Line diagnostics")
					map("[d", vim.diagnostic.goto_prev, "Previous diagnostic")
					map("]d", vim.diagnostic.goto_next, "Next diagnostic")
				end,
			})
		end,
	},

	-- Mason: LSP/DAP/Linter/Formatter installer
	{
		"williamboman/mason.nvim",
		cmd = "Mason",
		build = ":MasonUpdate",
		opts = {},
	},

	-- Bridge between mason and lspconfig
	{
		"williamboman/mason-lspconfig.nvim",
		event = { "BufReadPost", "BufNewFile" },
		dependencies = {
			"mason.nvim",
			"nvim-lspconfig",
		},
		opts = {
			ensure_installed = {
				"lua_ls",
				"gopls",
			},
			automatic_installation = true,
			handlers = {
				-- Default handler for all servers
				function(server_name)
					local capabilities = vim.lsp.protocol.make_client_capabilities()
					local ok, cmp_lsp = pcall(require, "cmp_nvim_lsp")
					if ok then
						capabilities = vim.tbl_deep_extend("force", capabilities, cmp_lsp.default_capabilities())
					end
					require("lspconfig")[server_name].setup({ capabilities = capabilities })
				end,
				-- Custom lua_ls configuration
				["lua_ls"] = function()
					local capabilities = vim.lsp.protocol.make_client_capabilities()
					local ok, cmp_lsp = pcall(require, "cmp_nvim_lsp")
					if ok then
						capabilities = vim.tbl_deep_extend("force", capabilities, cmp_lsp.default_capabilities())
					end
					require("lspconfig").lua_ls.setup({
						capabilities = capabilities,
						settings = {
							Lua = {
								workspace = { checkThirdParty = false },
								telemetry = { enable = false },
								diagnostics = { globals = { "vim" } },
							},
						},
					})
				end,
			},
		},
	},
}
