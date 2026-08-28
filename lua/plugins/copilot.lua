return {
	{
		"zbirenbaum/copilot.lua",
		cmd = "Copilot",
		build = ":Copilot auth",
		event = "InsertEnter",
		dependencies = {
			{
				"zbirenbaum/copilot-cmp",
				-- Upstream still calls the deprecated `client.is_stopped()` (dot syntax)
				-- instead of `client:is_stopped()`. Fix isn't merged yet:
				-- https://github.com/zbirenbaum/copilot-cmp/pull/133
				-- We patch the vendored file directly (see `build` below), which leaves
				-- a local git diff in the plugin checkout. `pin = true` stops `:Lazy
				-- update`/`sync` from trying to pull over that diff and failing.
				-- Once #133 merges: delete this `pin`, this `build`, then `x` + `I`
				-- the plugin in :Lazy to get a clean upstream checkout.
				pin = true,
				build = function(plugin)
					local path = plugin.dir .. "/lua/copilot_cmp/source.lua"
					local content = vim.fn.readfile(path)
					for i, line in ipairs(content) do
						content[i] = line:gsub("self%.client%.is_stopped%(%)", "self.client:is_stopped()")
					end
					vim.fn.writefile(content, path)
				end,
				config = function()
					require("copilot_cmp").setup()
				end,
			},
		},
		opts = {
			suggestion = {
				enabled = false,
			},
			panel = { enabled = false },
			filetypes = {
				markdown = true,
				help = true,
			},
		},
	},
}
