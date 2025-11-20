local status, packer = pcall(require, "packer")
if not status then
	print("Packer is not installed")
	return
end

vim.cmd([[packadd packer.nvim]])

packer.startup(function(use)
	use("wbthomason/packer.nvim")
	use({
		"svrana/neosolarized.nvim",
		requires = { "tjdevries/colorbuddy.nvim" },
	})
	use("nvim-lua/plenary.nvim")
	use("nvim-telescope/telescope.nvim") -- fuzzy finder
	use("nvim-telescope/telescope-file-browser.nvim") -- fuzzy finder file browser
	use({ "nvim-telescope/telescope-fzf-native.nvim", run = "make" })
	use("kyazdani42/nvim-web-devicons") -- File icons
	use("L3MON4D3/LuaSnip") -- Snippet
	use("hoob3rt/lualine.nvim")
	use("neovim/nvim-lspconfig")
	use("onsails/lspkind-nvim") -- vscode-like picograms
	use("hrsh7th/cmp-buffer")
	use("hrsh7th/cmp-nvim-lsp") -- nvim-cmp source for newvim's buil-in LSP
	use("hrsh7th/nvim-cmp") -- Completion
	use("preservim/tagbar") -- tagbar for vim
	use("liuchengxu/vista.vim")
	use("windwp/nvim-autopairs")
	use("windwp/nvim-ts-autotag")
	use("ThePrimeagen/harpoon") -- file navigation
	use("williamboman/mason.nvim") -- lsp installation tools
	use("williamboman/mason-lspconfig.nvim") -- lsp config helper

	use("stevearc/conform.nvim")

	use("kylechui/nvim-surround") -- surround stuff with quotes
	use("tpope/vim-commentary") -- comment out lines
	use("lewis6991/gitsigns.nvim")
	use("tpope/vim-fugitive")
	use("nvim-treesitter/nvim-treesitter-context")
	use({
		"nvim-treesitter/nvim-treesitter",
		run = ":TSUpdate",
	})
	use({
		"nvim-treesitter/playground",
		requires = "nvim-treesitter/nvim-treesitter",
	})
	use("tpope/vim-dotenv")
	use("tpope/vim-dadbod")
	use("kristijanhusak/vim-dadbod-ui")
	use("kristijanhusak/vim-dadbod-completion")
	use("stevearc/oil.nvim")
	use({
		"MeanderingProgrammer/render-markdown.nvim",
		after = { "nvim-treesitter" },
		requires = { "nvim-mini/mini.nvim", opt = true }, -- if you use the mini.nvim suite
		-- requires = { 'nvim-mini/mini.icons', opt = true }, -- if you use standalone mini plugins
		-- requires = { 'nvim-tree/nvim-web-devicons', opt = true }, -- if you prefer nvim-web-devicons
		config = function()
			require("render-markdown").setup({})
		end,
	})

	use("rcarriga/nvim-notify")
end)
