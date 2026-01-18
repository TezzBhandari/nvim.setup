-- return {
-- 	"neovim/nvim-lspconfig",
-- 	dependencies = {
-- 		"stevearc/conform.nvim",
-- 		"williamboman/mason.nvim",
-- 		"williamboman/mason-lspconfig.nvim",
-- 		"hrsh7th/cmp-nvim-lsp",
-- 		"hrsh7th/cmp-buffer",
-- 		"hrsh7th/cmp-path",
-- 		"hrsh7th/cmp-cmdline",
-- 		"hrsh7th/nvim-cmp",
-- 		"L3MON4D3/LuaSnip",
-- 		"saadparwaiz1/cmp_luasnip",
-- 		"j-hui/fidget.nvim",
-- 	},

-- 	config = function()
-- 		require("conform").setup({
-- 			formatters_by_ft = {
-- 				lua = { "stylua" },
-- 				go = { "gofmt" },
-- 				javascript = { "prettier" },
-- 				typescript = { "prettier" },
-- 				javascriptreact = { "prettier" },
-- 				typescriptreact = { "prettier" },
-- 				json = { "prettier" },
-- 				html = { "prettier" },
-- 				css = { "prettier" },
-- 				scss = { "prettier" },
-- 				proto = { "buf" },
-- 				sql = { "pgformatter" },
-- 				python = { "isort", "black" }, -- order matters: isort runs before black
-- 			},
-- 		})
-- 		vim.keymap.set("n", "<leader>ff", function()
-- 			require("conform").format()
-- 		end, { desc = "Format file" })

-- 		local cmp = require("cmp")
-- 		local cmp_lsp = require("cmp_nvim_lsp")
-- 		local capabilities = vim.tbl_deep_extend(
-- 			"force",
-- 			{},
-- 			vim.lsp.protocol.make_client_capabilities(),
-- 			cmp_lsp.default_capabilities()
-- 		)

-- 		require("fidget").setup({
-- 			notification = {
-- 				-- Don't hide potentially sensitive information
-- 				override_vim_notify = true, -- fidget takes over vim.notify
-- 				view = {
-- 					stack_upwards = false,
-- 				},
-- 				window = {
-- 					max_width = 60,
-- 					border = "rounded",
-- 				},
-- 			},
-- 		})
-- 		require("mason").setup()
-- 		require("mason-lspconfig").setup({
-- 			ensure_installed = {
-- 				"lua_ls",
-- 				"ts_ls",
-- 				"gopls",
-- 				"tailwindcss",
-- 				"buf_ls",
-- 				"cssls",
-- 				"html",
-- 				"postgres_lsp",
-- 				"pyright",
-- 			},
-- 			handlers = {
-- 				function(server_name) -- default handler (optional)
-- 					require("lspconfig")[server_name].setup({
-- 						capabilities = capabilities,
-- 					})
-- 				end,
-- 				["lua_ls"] = function()
-- 					local lspconfig = require("lspconfig")
-- 					lspconfig.lua_ls.setup({
-- 						capabilities = capabilities,
-- 						settings = {
-- 							Lua = {
-- 								runtime = { version = "Lua 5.1" },
-- 								diagnostics = {
-- 									globals = { "bit", "vim", "it", "describe", "before_each", "after_each" },
-- 								},
-- 							},
-- 						},
-- 					})
-- 				end,
-- 			},
-- 		})

-- 		-- protobuf lsp: doesn't work within mason-lspconfig handler
-- 		vim.lsp.enable("protols")

-- 		local cmp_select = { behavior = cmp.SelectBehavior.Select }

-- 		cmp.setup({
-- 			snippet = {
-- 				expand = function(args)
-- 					require("luasnip").lsp_expand(args.body) -- For `luasnip` users.
-- 				end,
-- 			},
-- 			mapping = cmp.mapping.preset.insert({
-- 				["<C-p>"] = cmp.mapping.select_prev_item(cmp_select),
-- 				["<C-n>"] = cmp.mapping.select_next_item(cmp_select),
-- 				["<CR>"] = cmp.mapping.confirm({ select = true }),
-- 				["<C-Space>"] = cmp.mapping.complete(),
-- 			}),
-- 			sources = cmp.config.sources({
-- 				{ name = "nvim_lsp" },
-- 				{ name = "luasnip" }, -- For luasnip users.
-- 			}, {
-- 				{ name = "buffer" },
-- 			}),
-- 		})

-- 		-- setup vim-dadbod
-- 		cmp.setup.filetype({ "sql" }, {
-- 			sources = {
-- 				{ name = "vim-dadbod-completion" },
-- 				{ name = "buffer" },
-- 			},
-- 		})

-- 		vim.diagnostic.config({
-- 			-- update_in_insert = true,
-- 			float = {
-- 				focusable = false,
-- 				style = "minimal",
-- 				border = "rounded",
-- 				source = "always",
-- 				header = "",
-- 				prefix = "",
-- 			},
-- 		})

-- 		vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
-- 		vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, {})
-- 		vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, {})
-- 		vim.keymap.set("n", "<leader>gi", vim.lsp.buf.implementation, {})
-- 		vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, {})
-- 	end,
-- }

-- File: ~/.config/nvim/lua/tezz/lazy/lsp.lua
return {
	"neovim/nvim-lspconfig",
	dependencies = {
		"stevearc/conform.nvim",
		"williamboman/mason.nvim",
		"williamboman/mason-lspconfig.nvim",
		"hrsh7th/nvim-cmp",
		"hrsh7th/cmp-nvim-lsp",
		"hrsh7th/cmp-buffer",
		"hrsh7th/cmp-path",
		"hrsh7th/cmp-cmdline",
		"L3MON4D3/LuaSnip",
		"saadparwaiz1/cmp_luasnip",
		"j-hui/fidget.nvim",
	},

	config = function()
		-- ========================
		-- Conform (formatter) setup
		-- ========================
		local conform = require("conform")
		conform.setup({
			formatters_by_ft = {
				lua = { "stylua" },
				go = { "gofmt" },
				javascript = { "prettier" },
				typescript = { "prettier" },
				javascriptreact = { "prettier" },
				typescriptreact = { "prettier" },
				json = { "prettier" },
				html = { "prettier" },
				css = { "prettier" },
				scss = { "prettier" },
				proto = { "buf" },
				sql = { "pgformatter" },
				python = { "isort", "black" },
			},
		})

		vim.keymap.set("n", "<leader>ff", function()
			conform.format()
		end, { desc = "Format file" })

		-- Optional: auto-format on save
		vim.api.nvim_create_autocmd("BufWritePre", {
			pattern = "*",
			callback = function()
				conform.format({ async = false })
			end,
		})

		-- ========================
		-- CMP (completion) setup
		-- ========================
		local cmp = require("cmp")
		local cmp_lsp = require("cmp_nvim_lsp")
		local capabilities =
			vim.tbl_deep_extend("force", vim.lsp.protocol.make_client_capabilities(), cmp_lsp.default_capabilities())

		local cmp_select = { behavior = cmp.SelectBehavior.Select }

		cmp.setup({
			snippet = {
				expand = function(args)
					require("luasnip").lsp_expand(args.body)
				end,
			},
			mapping = cmp.mapping.preset.insert({
				["<C-p>"] = cmp.mapping.select_prev_item(cmp_select),
				["<C-n>"] = cmp.mapping.select_next_item(cmp_select),
				["<CR>"] = cmp.mapping.confirm({ select = true }),
				["<C-Space>"] = cmp.mapping.complete(),
			}),
			sources = cmp.config.sources({
				{ name = "nvim_lsp" },
				{ name = "luasnip" },
			}, {
				{ name = "buffer" },
			}),
		})

		-- SQL filetype completion
		cmp.setup.filetype({ "sql" }, {
			sources = {
				{ name = "vim-dadbod-completion" },
				{ name = "buffer" },
			},
		})

		-- ========================
		-- Fidget (LSP progress) setup
		-- ========================
		require("fidget").setup({
			window = { max_width = 60, border = "rounded" },
			text = { spinner = "dots" },
		})

		-- ========================
		-- Mason setup
		-- ========================
		require("mason").setup()
		require("mason-lspconfig").setup({
			ensure_installed = {
				"lua_ls",
				"ts_ls",
				"gopls",
				"tailwindcss",
				"buf_ls",
				"cssls",
				"html",
				"pyright",
				"postgres_lsp",
			},
			automatic_installation = true,
		})

		-- ========================
		-- LSP servers setup
		-- ========================
		local servers = {
			"lua_ls",
			"ts_ls",
			"gopls",
			"tailwindcss",
			"buf_ls",
			"cssls",
			"html",
			"pyright",
			"postgres_lsp",
		}

		for _, server in ipairs(servers) do
			if server == "lua_ls" then
				vim.lsp.config(server, {
					capabilities = capabilities,
					settings = {
						Lua = {
							runtime = { version = "Lua 5.1" },
							diagnostics = {
								globals = { "vim", "it", "describe", "before_each", "after_each" },
							},
							workspace = { library = vim.api.nvim_get_runtime_file("", true) },
							telemetry = { enable = false },
						},
					},
				})
			elseif server == "buf_ls" or server == "postgres_lsp" then
				vim.lsp.config(server, { capabilities = capabilities })
			else
				vim.lsp.config(server, { capabilities = capabilities })
			end
			vim.lsp.enable(server)
		end

		-- ========================
		-- Diagnostics setup
		-- ========================
		vim.diagnostic.config({
			float = {
				focusable = false,
				style = "minimal",
				border = "rounded",
				source = true,
				header = "",
				prefix = "",
			},
		})

		-- ========================
		-- Keymaps using LspAttach autocmd
		-- ========================
		vim.api.nvim_create_autocmd("LspAttach", {
			callback = function(ev)
				local bufnr = ev.buf
				vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = bufnr })
				vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, { buffer = bufnr })
				vim.keymap.set("n", "<leader>gi", vim.lsp.buf.implementation, { buffer = bufnr })
				vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { buffer = bufnr })
				vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { buffer = bufnr })
			end,
		})
	end,
}
