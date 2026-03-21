return {
	-- Core plugin that allows Neovim to talk to LSP servers
	-- It does NOT install servers, only connects to them
	"neovim/nvim-lspconfig",

	dependencies = {
		-- Handles formatting using external tools (NOT LSP-based formatting)
		"stevearc/conform.nvim",

		-- Installs LSP servers, formatters, linters (like a package manager)
		"williamboman/mason.nvim",

		-- Bridges mason with lspconfig (auto-install + auto-configure)
		"williamboman/mason-lspconfig.nvim",

		-- Autocompletion engine (UI + logic)
		"hrsh7th/nvim-cmp",

		-- Allows LSP to provide completion suggestions to cmp
		"hrsh7th/cmp-nvim-lsp",

		-- Completion from current buffer text
		"hrsh7th/cmp-buffer",

		-- File path completion
		"hrsh7th/cmp-path",

		-- Command-line completion (:/ and :)
		"hrsh7th/cmp-cmdline",

		-- Snippet engine (expands predefined code templates)
		"L3MON4D3/LuaSnip",

		-- Connects snippets to completion engine
		"saadparwaiz1/cmp_luasnip",

		-- Shows LSP progress (loading, indexing, etc.)
		"j-hui/fidget.nvim",
	},

	config = function()
		-- ========================
		-- Conform (formatter) setup
		-- ========================

		local conform = require("conform")

		conform.setup({
			formatters_by_ft = {
				-- Each filetype maps to one or more formatters

				lua = { "stylua" }, -- Lua formatter
				go = { "gofmt" }, -- Go formatter
				javascript = { "prettier" },
				typescript = { "prettier" },
				javascriptreact = { "prettier" },
				typescriptreact = { "prettier" },
				json = { "prettier" },
				html = { "prettier" },
				css = { "prettier" },
				scss = { "prettier" },

				sql = { "pg_format" }, -- PostgreSQL formatter

				proto = { "buf" }, -- protobuf formatter

				-- Python uses TWO formatters:
				-- isort → sorts imports
				-- black → formats code
				python = { "isort", "black" },
			},
		})

		-- Manual formatting shortcut
		vim.keymap.set("n", "<leader>ff", function()
			conform.format()
		end, { desc = "Format file" })

		-- Automatically format before saving file
		vim.api.nvim_create_autocmd("BufWritePre", {
			pattern = "*",
			callback = function()
				-- async = false → blocks until formatting finishes
				conform.format({ async = false })
			end,
		})

		-- ========================
		-- CMP (completion) setup
		-- ========================

		local cmp = require("cmp")
		local cmp_lsp = require("cmp_nvim_lsp")

		-- Extend LSP capabilities to support completion
		-- Without this, LSP won't send completion data to cmp
		local capabilities =
			vim.tbl_deep_extend("force", vim.lsp.protocol.make_client_capabilities(), cmp_lsp.default_capabilities())

		-- Defines selection behavior in completion menu
		local cmp_select = { behavior = cmp.SelectBehavior.Select }

		cmp.setup({
			-- Snippet expansion logic
			snippet = {
				expand = function(args)
					require("luasnip").lsp_expand(args.body)
				end,
			},

			-- Key mappings inside completion menu
			mapping = cmp.mapping.preset.insert({
				["<C-p>"] = cmp.mapping.select_prev_item(cmp_select), -- previous suggestion
				["<C-n>"] = cmp.mapping.select_next_item(cmp_select), -- next suggestion
				["<CR>"] = cmp.mapping.confirm({ select = true }), -- accept suggestion
				["<C-Space>"] = cmp.mapping.complete(), -- trigger completion manually
			}),

			-- Sources for completion suggestions
			sources = cmp.config.sources({
				{ name = "nvim_lsp" }, -- LSP suggestions (most important)
				{ name = "luasnip" }, -- snippets
			}, {
				{ name = "buffer" }, -- fallback: words in current file
			}),
		})

		-- Special completion config ONLY for SQL files
		cmp.setup.filetype({ "sql" }, {
			sources = {
				-- DB-aware completion (tables, columns)
				{ name = "vim-dadbod-completion" },

				-- fallback
				{ name = "buffer" },
			},
		})

		-- ========================
		-- Fidget (LSP progress) setup
		-- ========================

		require("fidget").setup({
			window = {
				max_width = 60,
				border = "rounded",
			},
			text = {
				spinner = "dots", -- loading animation
			},
		})

		-- ========================
		-- Mason setup
		-- ========================

		require("mason").setup()

		require("mason-lspconfig").setup({
			ensure_installed = {
				-- These LSP servers will be auto-installed

				"lua_ls", -- Lua
				"ts_ls", -- TypeScript/JavaScript
				"gopls", -- Go
				"tailwindcss", -- Tailwind CSS
				"buf_ls", -- Protobuf
				"sqls", -- SQL
				"cssls", -- CSS
				"html", -- HTML
				"pyright", -- Python
			},

			-- Automatically install missing servers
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
			"sqls",
		}

		-- Loop through each server and configure it
		for _, server in ipairs(servers) do
			if server == "lua_ls" then
				-- Special config for Lua (Neovim-specific)
				vim.lsp.config(server, {
					capabilities = capabilities,
					settings = {
						Lua = {
							runtime = { version = "Lua 5.1" },

							-- Prevent "vim is undefined" error
							diagnostics = {
								globals = { "vim", "it", "describe", "before_each", "after_each" },
							},

							-- Makes LSP aware of Neovim runtime files
							workspace = {
								library = vim.api.nvim_get_runtime_file("", true),
							},

							telemetry = { enable = false },
						},
					},
				})
			else
				-- Default setup for all other servers
				vim.lsp.config(server, { capabilities = capabilities })
			end

			-- Actually enable the LSP server
			vim.lsp.enable(server)
		end

		-- ========================
		-- Diagnostics (errors UI)
		-- ========================

		vim.diagnostic.config({
			float = {
				focusable = false,
				style = "minimal",
				border = "rounded",
				source = true, -- show which LSP produced error
				header = "",
				prefix = "",
			},
		})

		-- ========================
		-- Keymaps (only when LSP attaches)
		-- ========================

		vim.api.nvim_create_autocmd("LspAttach", {
			callback = function(ev)
				local bufnr = ev.buf

				-- Hover documentation
				vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = bufnr })

				-- Go to definition
				vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, { buffer = bufnr })

				-- Go to implementation
				vim.keymap.set("n", "<leader>gi", vim.lsp.buf.implementation, { buffer = bufnr })

				-- Code actions (fixes, refactors)
				vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { buffer = bufnr })

				-- Rename symbol
				vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { buffer = bufnr })
			end,
		})
	end,
}
