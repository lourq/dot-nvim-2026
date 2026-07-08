return {
	"epwalsh/obsidian.nvim",
	version = "*",
	lazy = true,
	ft = "markdown",
	dependencies = {
		"nvim-lua/plenary.nvim",
	},
	opts = {
		workspaces = {
			{
				name = "notes",
				path = "~/vaults/",
			},
		},
		daily_notes = {
    -- Optional, if you keep daily notes in a separate directory.
			folder = "dailies",
    -- Optional, if you want to change the date format for the ID of daily notes.
			date_format = "%Y-%m-%d",
    -- Optional, if you want to change the date format of the default alias of daily notes.
			alias_format = "%B %-d, %Y",
    -- Optional, default tags to add to each new daily note created.
			default_tags = { "daily-notes" },
    -- Optional, if you want to automatically insert a template from your template directory like 'daily.md'
			-- template = "daily.md",
		},
		completion = {
			nvim_cmp = true,
			min_chars = 2,
		},
		new_notes_location = "current_dir",
		-- templates = {
		-- 	folder = "~/vaults/templates",
		-- 	date_format = "%Y-%m-%d",
		-- 	time_format = "%H:%M",
		-- 	substitutions = {},
		-- },
		wiki_link_func = function(opts)
			return string.format("[[%s]]", opts.path)
		end,
		mappings = {
			["gf"] = {
				action = function()
					return require("obsidian").util.gf_passthrough()
				end,
				opts = { noremap = false, expr = true, buffer = true },
			}
		},
		ui = {
			enable = true,
			checkboxes = {
				[" "] = { char = "󰄱", hl_group = "ObsidianTodo" },
				["x"] = { char = "", hl_group = "ObsidianDone" },
        [">"] = { char = "󱅶", hl_group = "ObsidianInProgress"},
        ["!"] = { char = "󱋬", hl_group = "ObsidianCancelled"},
        ["-"] = { char = "󰄶", hl_group = "ObsidianOnHold"}

			},
		},
	},
}
