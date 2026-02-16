return {
	"neovim/nvim-lspconfig",
	dependencies = {
		'saghen/blink.cmp',
		{
			"folke/lazydev.nvim",
			opts = {
				library = {
					{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
				},
			},
		},
	},
	config = function()
		local capabilities = require('blink.cmp').get_lsp_capabilities()


		-- Configurar diagnósticos para mostrar mensagens inline
		vim.diagnostic.config({
			virtual_text = true,   -- Mostrar mensagens ao lado da linha
			signs = true,          -- Mostrar símbolos na coluna de sinais
			underline = true,      -- Sublinhar erros
			update_in_insert = false, -- Não atualizar em modo insert
			severity_sort = true,  -- Ordenar por severidade
			float = {
				border = 'rounded',
				source = true,
				header = '',
				prefix = '',
			},
		})

		-- C/Cpp LSP
		vim.lsp.config.clangd = {
			cmd = { 'clangd' },
			filetypes = { 'c', 'cpp', 'objc', 'objcpp', 'cuda', 'proto' },
			root_markers = { '.clangd', '.clang-tidy', '.clang-format', 'compile_commands.json', 'compile_flags.txt', 'configure.ac', '.git' },
			capabilities = capabilities,
		}
		-- Nix LSP
		vim.lsp.config.nil_ls = {
			cmd = { 'nil' },
			filetypes = { 'nix' },
			root_markers = { 'flake.nix', '.git' },
			capabilities = capabilities,
			settings = {
				["nil"] = {
					formatting = {
						command = { "nixfmt" },
					},
				}
			}
		}

		-- Python LSP
		vim.lsp.config.pyright = {
			cmd = { 'pyright-langserver', '--stdio' },
			filetypes = { 'python' },
			root_markers = { 'pyproject.toml', 'setup.py', 'setup.cfg', 'requirements.txt', 'Pipfile', '.git' },
			capabilities = capabilities,
		}

		-- Lua LSP
		vim.lsp.config.lua_ls = {
			cmd = { 'lua-language-server' },
			filetypes = { 'lua' },
			root_markers = { '.luarc.json', '.luarc.jsonc', '.luacheckrc', '.stylua.toml', 'stylua.toml', 'selene.toml', 'selene.yml', '.git' },
			capabilities = capabilities,
			settings = {
				Lua = {
					diagnostics = {
						globals = { "vim", "it", "describe", "before_each", "after_each" },
					}
				}
			}
		}
		vim.api.nvim_create_autocmd('LspAttach', {
			desc = 'LSP actions',
			callback = function(event)
				local opts = { buffer = event.buf }

				vim.keymap.set('n', 'K', '<cmd>lua vim.lsp.buf.hover()<cr>', opts)
				vim.keymap.set('n', 'gd', '<cmd>lua vim.lsp.buf.definition()<cr>', opts)
				vim.keymap.set('n', 'gD', '<cmd>lua vim.lsp.buf.declaration()<cr>', opts)
				vim.keymap.set('n', 'gi', '<cmd>lua vim.lsp.buf.implementation()<cr>', opts)
				vim.keymap.set('n', 'go', '<cmd>lua vim.lsp.buf.type_definition()<cr>', opts)
				vim.keymap.set('n', 'gr', '<cmd>lua vim.lsp.buf.references()<cr>', opts)
				vim.keymap.set('n', 'gs', '<cmd>lua vim.lsp.buf.signature_help()<cr>', opts)
				vim.keymap.set('n', '<F2>', '<cmd>lua vim.lsp.buf.rename()<cr>', opts)
				vim.keymap.set({ 'n', 'x' }, '<F3>', '<cmd>lua vim.lsp.buf.format({async = true})<cr>', opts)
				vim.keymap.set('n', '<F4>', '<cmd>lua vim.lsp.buf.code_action()<cr>', opts)
			end,
		})

		-- Habilitar os LSPs
		vim.lsp.enable('clangd')
		vim.lsp.enable('nil_ls')
		vim.lsp.enable('pyright')
		vim.lsp.enable('lua_ls')
	end,
}
