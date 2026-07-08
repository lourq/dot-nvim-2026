return {
	{
		"nvim-tree/nvim-web-devicons",
		lazy = true,
	},

	{
		"folke/snacks.nvim",
		priority = 1000,
		lazy = false,
		opts = {
			dashboard = {
				preset = {
					pick = "telescope.nvim",
					keys = {
						{
							icon = "􀡢",
							key = "f",
							desc = "Find File",
							action = ":lua Snacks.dashboard.pick('files')",
						},
						{ icon = "􀣘", key = "n", desc = "New File", action = ":ene | startinsert" },
						{
							icon = "􁇥",
							key = "g",
							desc = "Find Text",
							action = ":lua Snacks.dashboard.pick('live_grep')",
						},
						{
							icon = "􀉂",
							key = "r",
							desc = "Recent Files",
							action = ":lua Snacks.dashboard.pick('oldfiles')",
						},
						{
							icon = "􀍟",
							key = "c",
							desc = "Config",
							action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
						},
						{ icon = "􀩵", key = "s", desc = "Restore Session", section = "session" },
						{ icon = "􀖃 ", key = "l", desc = "Lazy", action = ":Lazy" },
						{ icon = "􁏨", key = "q", desc = "Quit", action = ":qa" },
					},
				},
				sections = {
					{
						section = "terminal",
						cmd = "chafa --format=symbols --symbols=block --work=9 --size=60x17 ~/.config/nvim/assets/logo.jpg",
						height = 17,
						padding = 1,
					},
					{
						pane = 2,
						{ section = "keys", gap = 1, padding = 1 },
						{ section = "startup" },
					},
				},
			},
		},
	},

	{
		"NvChad/nvim-colorizer.lua",
		ft = { "css", "scss", "sass", "less" },
		config = function()
			require("colorizer").setup({
				css = { css = true },
				scss = { css = true },
				sass = { css = true },
				less = { css = true },
			}, {
				mode = "background",
			})
		end,
	},
}
