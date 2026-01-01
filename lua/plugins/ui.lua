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
							icon = "󰱽",
							key = "f",
							desc = "Find File",
							action = ":lua Snacks.dashboard.pick('files')",
						},
						{ icon = "", key = "n", desc = "New File", action = ":ene | startinsert" },
						{
							icon = "󱈅",
							key = "g",
							desc = "Find Text",
							action = ":lua Snacks.dashboard.pick('live_grep')",
						},
						{
							icon = "",
							key = "r",
							desc = "Recent Files",
							action = ":lua Snacks.dashboard.pick('oldfiles')",
						},
						{
							icon = "",
							key = "c",
							desc = "Config",
							action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
						},
						{ icon = "", key = "s", desc = "Restore Session", section = "session" },
						{ icon = "󰒲 ", key = "l", desc = "Lazy", action = ":Lazy" },
						{ icon = "󰈆", key = "q", desc = "Quit", action = ":qa" },
					},
				},
				sections = {
					{
						section = "terminal",
						cmd = "chafa ~/.config/nvim/assets/logo.jpg --format symbols --symbols vhalf --size 60x17 --stretch",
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
}
