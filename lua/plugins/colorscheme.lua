return {
	{
		"catppuccin/nvim",
		name = "catppuccin",
		priority = 1000,
		opts = {
			flavour = "mocha",
			integrations = {
				cmp = true,
				gitsigns = true,
				treesitter = true,
				which_key = true,
				telescope = { enabled = true },
			},
		},
		config = function(_, opts)
			require("catppuccin").setup(opts)
		end,
	},
	{ "nyoom-engineering/oxocarbon.nvim" },
	{ "nikolvs/vim-sunbather" },
}
