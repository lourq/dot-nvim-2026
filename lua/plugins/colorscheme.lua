-- Прозрачность по умолчанию включена
vim.g.transparent_enabled = true

local function toggle_transparency()
	vim.g.transparent_enabled = not vim.g.transparent_enabled
	vim.cmd.colorscheme("custom")
	local status = vim.g.transparent_enabled and "ON" or "OFF"
	vim.notify("Transparency: " .. status, vim.log.levels.INFO)
end

-- Устанавливаем custom тему при старте
vim.api.nvim_create_autocmd("VimEnter", {
	callback = function()
		vim.cmd.colorscheme("custom")
	end,
})

-- Кимап для переключения прозрачности
vim.keymap.set("n", "<leader>ut", toggle_transparency, { desc = "Toggle transparency" })

return {
	{
		"catppuccin/nvim",
		name = "catppuccin",
		lazy = true,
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
	},
	{ "nyoom-engineering/oxocarbon.nvim", lazy = true },
	{ "nikolvs/vim-sunbather", lazy = true },
}
