local plugins = {
	{
		"mfussenegger/nvim-lint",
		event = "VeryLazy",
		config = function()
			require("configs.lint")
		end,
	},
	{
		"christoomey/vim-tmux-navigator",
		lazy = false,
	},
	{
		"lervag/vimtex",
		lazy = false,
		config = function()
			vim.g.vimtex_view_method = "zathura"
		end,
		ft = "tex",
	},
	{
		"mfussenegger/nvim-dap",
		event = "VeryLazy",
		dependencies = {
			"nvim-neotest/nvim-nio",
			"rcarriga/nvim-dap-ui",
			"mfussenegger/nvim-dap-python",
			"theHamsta/nvim-dap-virtual-text",
		},
	},
	{
		"williamboman/mason.nvim",
		opts = {
			ensure_installed = {
				"clangd",
				"clang-format",
				"codelldb",
				"eslint-lsp",
				"prettier",
				"pyright",
				"typescript-language-server",
			},
		},
	},
	{
		"jay-babu/mason-nvim-dap.nvim",
		event = "VeryLazy",
		dependencies = {
			"williamboman/mason.nvim",
			"mfussenegger/nvim-dap",
		},

		config = function()
			require("configs.mason-nvim-dap")
		end,
	},
	{
		"nvimtools/none-ls.nvim",
		event = "VeryLazy",
		opts = function()
			return require("configs.null-ls")
		end,
	},
	{
		"neovim/nvim-lspconfig",
		config = function()
			require("nvchad.configs.lspconfig")
			require("configs.lspconfig")
		end,
	},
	{
		"NeogitOrg/neogit",
		dependencies = {
			"nvim-lua/plenary.nvim", -- required
			"sindrets/diffview.nvim", -- optional - Diff integration

			-- Only one of these is needed.
			"nvim-telescope/telescope.nvim", -- optional
			"ibhagwan/fzf-lua", -- optional
			"echasnovski/mini.pick", -- optional
		},
		config = true,
	},
	{ "catppuccin/nvim", name = "catppuccin", priority = 1000 },
	{ "echasnovski/mini.icons", version = false },
	{ "akinsho/git-conflict.nvim", version = "v2.1.0", config = true },
	{
		"chomosuke/typst-preview.nvim",
		lazy = false, -- or ft = 'typst'
		version = "1.*",
		opts = {}, -- lazy.nvim will implicitly calls `setup {}`
	},
	{
		"jmbuhr/otter.nvim",
		dependencies = {
			"nvim-treesitter/nvim-treesitter",
		},
		ft = { "quarto", "qmd" }, -- Load for Quarto files
	},
	{
		"quarto-dev/quarto-nvim",
		dependencies = {
			"jmbuhr/otter.nvim",
			"nvim-treesitter/nvim-treesitter",
		},

		ft = { "quarto", "qmd", "rmd" }, -- Load for Quarto files
		config = function()
			require("configs.quarto")
		end,
	},

	-- install markdown-preview.nvim without yarn or npm
	-- see: https://github.com/iamcco/markdown-preview.nvim/issues/690
	{
		"iamcco/markdown-preview.nvim",
		cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
		ft = { "markdown" },
		build = function()
			vim.cmd([[Lazy load markdown-preview.nvim]])
			vim.fn["mkdp#util#install"]()
		end,
	},
	{
		"allaman/emoji.nvim",
		ft = { "markdown", "typst", "tex" }, -- adjust to your needs
		-- make keymaps also lazy-load the plugin
		keys = {
			{ "<leader>fe", "<cmd>Telescope emoji<cr>", desc = "telescope find emoji" },
		},
		dependencies = { "nvim-telescope/telescope.nvim" },
		opts = {},
		config = function(_, opts)
			require("emoji").setup(opts)
			require("telescope").load_extension("emoji")
		end,
	},
}

return plugins
