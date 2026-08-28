-- Прозрачность по умолчанию включена
vim.g.transparent_enabled = false

local function toggle_transparency()
  local supported = { custom = true, ["vscode-dark"] = true }
  if not supported[vim.g.colors_name] then
    vim.notify("Current colorscheme does not support transparency toggle.", vim.log.levels.WARN)
    return
  end
  local current_scheme = vim.g.colors_name or "custom"
  vim.g.transparent_enabled = not vim.g.transparent_enabled
  vim.cmd.colorscheme(current_scheme)
  local status = vim.g.transparent_enabled and "ON" or "OFF"
  vim.notify("Transparency: " .. status, vim.log.levels.INFO)
end

-- Кимап для переключения прозрачности
vim.keymap.set("n", "<leader>ut", toggle_transparency, { desc = "Toggle transparency" })

return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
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
  {
    "Mofiqul/vscode.nvim",
    name = "vscode",
    lazy = false
  },
  {
    "bluz71/vim-moonfly-colors",
    name = "moonfly",
    lazy = false
  },
  {
    "rose-pine/neovim",
    name = "rose-pine",
    -- config = function()
    --   vim.cmd("colorscheme rose-pine")
    -- end
  }
}
