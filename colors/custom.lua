-- Custom colorscheme based on VSCode theme
vim.cmd("hi clear")
if vim.fn.exists("syntax_on") then
	vim.cmd("syntax reset")
end
vim.o.termguicolors = true
vim.g.colors_name = "custom"

-- Прозрачность (по умолчанию включена)
-- if vim.g.transparent_enabled == nil then
-- 	vim.g.transparent_enabled = true
-- end

local hi = function(name, opts)
	vim.api.nvim_set_hl(0, name, opts)
end

-- Палитра
local c = {
	white = "#ffffff",
	black = "#0f0f0f",
	surface = "#1a1a1a",
	fg = "#c9d1d9",
	gray = "#808080",
	gray_dark = "#363636",
	border = "#444444",
	scrollbar = "#555555",

	pink = "#f7a0d3",
	purple = "#a27ae3",
	lilac = "#d1b4fb",
	peach = "#ffc9aa",
	orange = "#ff9068",
	mint = "#7bedbb",

	visual = "#3d2a35",

	red = "#f14c4c",
	red_light = "#ffa198",
	yellow = "#cca700",
	blue = "#59a4f9",

	git_add = "#487e02",
	git_change = "#1b81a8",

	diff_add = "#1e2a1e",
	diff_change = "#1a2a30",
	diff_delete = "#2a1a1a",
	diff_text = "#2a3a40",
}

local bg = vim.g.transparent_enabled and "NONE" or c.black
local bg_float = vim.g.transparent_enabled and "NONE" or c.surface
local bg_cursor = vim.g.transparent_enabled and "NONE" or c.surface

-- Editor
hi("Normal", { fg = c.white, bg = bg })
hi("NormalFloat", { fg = c.white, bg = bg_float })
hi("FloatBorder", { fg = c.border, bg = bg_float })
hi("CursorLine", { bg = bg_cursor })
hi("CursorLineNr", { fg = c.pink })
hi("LineNr", { fg = c.border })
hi("Visual", { bg = c.visual })
hi("Search", { fg = c.black, bg = c.pink })
hi("IncSearch", { fg = c.black, bg = c.purple })
hi("CursorColumn", { bg = bg_cursor })
hi("ColorColumn", { bg = c.surface })
hi("SignColumn", { fg = c.border, bg = bg })
hi("EndOfBuffer", { fg = c.black })
hi("MatchParen", { fg = c.pink, bold = true })
hi("NonText", { fg = c.gray_dark })
hi("SpecialKey", { fg = c.gray_dark })
hi("Whitespace", { fg = c.gray_dark })
hi("Folded", { fg = c.gray, bg = c.surface })
hi("FoldColumn", { fg = c.border, bg = bg })
hi("Conceal", { fg = c.gray })
hi("Directory", { fg = c.purple })
hi("Title", { fg = c.purple, bold = true })
hi("ErrorMsg", { fg = c.red })
hi("WarningMsg", { fg = c.yellow })
hi("MoreMsg", { fg = c.mint })
hi("ModeMsg", { fg = c.white })
hi("Question", { fg = c.mint })
hi("WildMenu", { fg = c.black, bg = c.pink })

-- Syntax
hi("Comment", { fg = c.gray, italic = true })
hi("Constant", { fg = c.lilac })
hi("String", { fg = c.peach })
hi("Character", { fg = c.peach })
hi("Number", { fg = c.lilac })
hi("Boolean", { fg = c.lilac })
hi("Float", { fg = c.lilac })

hi("Identifier", { fg = c.fg })
hi("Function", { fg = c.mint })

hi("Statement", { fg = c.pink })
hi("Conditional", { fg = c.pink })
hi("Repeat", { fg = c.pink })
hi("Label", { fg = c.pink })
hi("Operator", { fg = c.pink })
hi("Keyword", { fg = c.pink })
hi("Exception", { fg = c.pink })

hi("PreProc", { fg = c.pink })
hi("Include", { fg = c.pink })
hi("Define", { fg = c.pink })
hi("Macro", { fg = c.pink })
hi("PreCondit", { fg = c.pink })

hi("Type", { fg = c.purple })
hi("StorageClass", { fg = c.pink })
hi("Structure", { fg = c.purple })
hi("Typedef", { fg = c.purple })

hi("Special", { fg = c.orange })
hi("SpecialChar", { fg = c.orange })
hi("Tag", { fg = c.orange })
hi("Delimiter", { fg = c.fg })
hi("SpecialComment", { fg = c.gray })
hi("Debug", { fg = c.red_light })

hi("Underlined", { fg = c.purple, underline = true })
hi("Error", { fg = c.red_light })
hi("Todo", { fg = c.black, bg = c.pink, bold = true })

-- Treesitter
hi("@variable", { fg = c.fg })
hi("@variable.builtin", { fg = c.purple })
hi("@variable.parameter", { fg = c.fg })
hi("@variable.member", { fg = c.fg })

hi("@constant", { fg = c.lilac })
hi("@constant.builtin", { fg = c.lilac })
hi("@constant.macro", { fg = c.lilac })

hi("@module", { fg = c.lilac })
hi("@module.builtin", { fg = c.lilac })
hi("@namespace", { fg = c.lilac })
hi("@label", { fg = c.purple })

hi("@string", { fg = c.peach })
hi("@string.escape", { fg = c.orange })
hi("@string.regexp", { fg = c.peach })
hi("@string.special", { fg = c.orange })

hi("@character", { fg = c.peach })
hi("@number", { fg = c.lilac })
hi("@boolean", { fg = c.lilac })
hi("@float", { fg = c.lilac })

hi("@function", { fg = c.mint })
hi("@function.builtin", { fg = c.mint })
hi("@function.call", { fg = c.mint })
hi("@function.macro", { fg = c.mint })
hi("@function.method", { fg = c.mint })
hi("@function.method.call", { fg = c.mint })

hi("@constructor", { fg = c.mint })
hi("@operator", { fg = c.pink })

hi("@keyword", { fg = c.pink })
hi("@keyword.coroutine", { fg = c.pink })
hi("@keyword.function", { fg = c.pink })
hi("@keyword.operator", { fg = c.pink })
hi("@keyword.import", { fg = c.pink })
hi("@keyword.type", { fg = c.pink })
hi("@keyword.modifier", { fg = c.pink })
hi("@keyword.repeat", { fg = c.pink })
hi("@keyword.return", { fg = c.pink })
hi("@keyword.exception", { fg = c.pink })
hi("@keyword.conditional", { fg = c.pink })

hi("@punctuation.delimiter", { fg = c.fg })
hi("@punctuation.bracket", { fg = c.fg })
hi("@punctuation.special", { fg = c.pink })

hi("@comment", { fg = c.gray, italic = true })

hi("@type", { fg = c.purple })
hi("@type.builtin", { fg = c.purple })
hi("@type.definition", { fg = c.purple })
hi("@type.qualifier", { fg = c.pink })

hi("@attribute", { fg = c.lilac })
hi("@property", { fg = c.fg })

hi("@tag", { fg = c.orange })
hi("@tag.attribute", { fg = c.purple })
hi("@tag.delimiter", { fg = c.gray })

-- LSP Semantic tokens
hi("@lsp.type.class", { fg = c.purple })
hi("@lsp.type.decorator", { fg = c.lilac })
hi("@lsp.type.enum", { fg = c.purple })
hi("@lsp.type.enumMember", { fg = c.lilac })
hi("@lsp.type.function", { fg = c.mint })
hi("@lsp.type.interface", { fg = c.purple })
hi("@lsp.type.macro", { fg = c.pink })
hi("@lsp.type.method", { fg = c.mint })
hi("@lsp.type.namespace", { fg = c.lilac })
hi("@lsp.type.parameter", { fg = c.fg })
hi("@lsp.type.property", { fg = c.fg })
hi("@lsp.type.struct", { fg = c.purple })
hi("@lsp.type.type", { fg = c.purple })
hi("@lsp.type.typeParameter", { fg = c.purple })
hi("@lsp.type.variable", { fg = c.fg })

hi("@lsp.typemod.variable.readonly", { fg = c.lilac })
hi("@lsp.typemod.variable.defaultLibrary", { fg = c.lilac })
hi("@lsp.typemod.property.readonly", { fg = c.lilac })
hi("@lsp.mod.readonly", { fg = c.lilac })
hi("@lsp.mod.defaultLibrary", { fg = c.lilac })

-- Diagnostics
hi("DiagnosticError", { fg = c.red })
hi("DiagnosticWarn", { fg = c.yellow })
hi("DiagnosticInfo", { fg = c.blue })
hi("DiagnosticHint", { fg = c.gray })

hi("DiagnosticUnderlineError", { undercurl = true, sp = c.red })
hi("DiagnosticUnderlineWarn", { undercurl = true, sp = c.yellow })
hi("DiagnosticUnderlineInfo", { undercurl = true, sp = c.blue })
hi("DiagnosticUnderlineHint", { undercurl = true, sp = c.gray })

hi("DiagnosticVirtualTextError", { fg = c.red })
hi("DiagnosticVirtualTextWarn", { fg = c.yellow })
hi("DiagnosticVirtualTextInfo", { fg = c.blue })
hi("DiagnosticVirtualTextHint", { fg = c.gray })

hi("LspReferenceText", { bg = c.gray_dark })
hi("LspReferenceRead", { bg = c.gray_dark })
hi("LspReferenceWrite", { bg = c.gray_dark })

-- Git
hi("GitSignsAdd", { fg = c.git_add })
hi("GitSignsChange", { fg = c.git_change })
hi("GitSignsDelete", { fg = c.red })
hi("DiffAdd", { bg = c.diff_add })
hi("DiffChange", { bg = c.diff_change })
hi("DiffDelete", { bg = c.diff_delete })
hi("DiffText", { bg = c.diff_text })

-- UI elements
hi("Pmenu", { fg = c.white, bg = c.surface })
hi("PmenuSel", { fg = c.white, bg = c.purple })
hi("PmenuSbar", { bg = c.gray_dark })
hi("PmenuThumb", { bg = c.scrollbar })

hi("TabLine", { fg = c.white, bg = c.gray_dark })
hi("TabLineFill", { bg = bg })
hi("TabLineSel", { fg = c.purple, bg = bg })

hi("StatusLine", { fg = c.white, bg = bg })
hi("StatusLineNC", { fg = c.gray, bg = bg })

hi("WinSeparator", { fg = c.border })
hi("VertSplit", { fg = c.border })

-- Telescope
hi("TelescopeBorder", { fg = c.border })
hi("TelescopePromptBorder", { fg = c.border })
hi("TelescopeResultsBorder", { fg = c.border })
hi("TelescopePreviewBorder", { fg = c.border })
hi("TelescopeSelection", { bg = c.gray_dark })
hi("TelescopeMatching", { fg = c.pink, bold = true })
hi("TelescopeNormal", { fg = c.fg, bg = bg })
hi("TelescopePromptNormal", { fg = c.white, bg = bg })
hi("TelescopeResultsNormal", { fg = c.fg, bg = bg })
hi("TelescopePreviewNormal", { fg = c.fg, bg = bg })

-- WhichKey
hi("WhichKey", { fg = c.purple })
hi("WhichKeyGroup", { fg = c.mint })
hi("WhichKeyDesc", { fg = c.fg })
hi("WhichKeySeparator", { fg = c.border })

-- Trouble
hi("TroubleNormal", { fg = c.fg, bg = bg })

-- Dashboard
hi("SnacksDashboardHeader", { fg = c.purple })
hi("SnacksDashboardFooter", { fg = c.gray })
hi("SnacksDashboardKey", { fg = c.pink })
hi("SnacksDashboardDesc", { fg = c.fg })
hi("SnacksDashboardIcon", { fg = c.purple })

-- Indent guides
hi("IblIndent", { fg = c.gray_dark })
hi("IblScope", { fg = c.purple })

-- Cmp
hi("CmpItemAbbrMatch", { fg = c.pink, bold = true })
hi("CmpItemAbbrMatchFuzzy", { fg = c.pink, bold = true })
hi("CmpItemKindFunction", { fg = c.mint })
hi("CmpItemKindMethod", { fg = c.mint })
hi("CmpItemKindVariable", { fg = c.fg })
hi("CmpItemKindKeyword", { fg = c.pink })
hi("CmpItemKindText", { fg = c.fg })
hi("CmpItemKindClass", { fg = c.purple })
hi("CmpItemKindInterface", { fg = c.purple })
hi("CmpItemKindModule", { fg = c.lilac })
hi("CmpItemKindProperty", { fg = c.orange })
hi("CmpItemKindField", { fg = c.orange })
hi("CmpItemKindConstant", { fg = c.lilac })
hi("CmpItemKindSnippet", { fg = c.peach })
hi("CmpItemKindConstructor", { fg = c.mint })
hi("CmpItemKindEnum", { fg = c.purple })
hi("CmpItemKindEnumMember", { fg = c.lilac })
hi("CmpItemKindStruct", { fg = c.purple })
hi("CmpItemKindEvent", { fg = c.orange })
hi("CmpItemKindOperator", { fg = c.pink })
hi("CmpItemKindTypeParameter", { fg = c.purple })
hi("CmpItemKindUnit", { fg = c.lilac })
hi("CmpItemKindValue", { fg = c.lilac })
hi("CmpItemKindFile", { fg = c.fg })
hi("CmpItemKindFolder", { fg = c.fg })
hi("CmpItemKindReference", { fg = c.pink })
hi("CmpItemKindColor", { fg = c.peach })
