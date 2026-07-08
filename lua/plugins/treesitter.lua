return {
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		event = { "BufReadPre", "BufNewFile", "VeryLazy" },
		lazy = false,
		main = "nvim-treesitter",
		opts = {
			ensure_installed = {
				"bash",
				"c",
				"html",
				"javascript",
				"json",
				"lua",
				"luadoc",
				"markdown",
				"markdown_inline",
				"python",
				"query",
				"regex",
				"tsx",
				"typescript",
				"vim",
				"vimdoc",
				"yaml",
        "go"
			},
			auto_install = true,
			highlight = { enable = true },
			indent = { enable = true },
		},
	},
}
