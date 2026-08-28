-- vscode-dark colorscheme — faithful VSCode "Dark Modern" / Dark+ palette
-- Sibling of colors/custom.lua (same structure, different colors)
vim.cmd("hi clear")
if vim.fn.exists("syntax_on") then
	vim.cmd("syntax reset")
end
vim.o.termguicolors = true
vim.g.colors_name = "vscode-dark"

-- Прозрачность (по умолчанию выключена для этой темы)
if vim.g.transparent_enabled == nil then
	vim.g.transparent_enabled = false
end

local hi = function(name, opts)
	vim.api.nvim_set_hl(0, name, opts)
end

-- VSCode Dark Modern palette
local c = {
	bg = "#0E0E0E",
	bg_alt = "#181818",
	bg_float = "#252526",
	bg_sel = "#264f78",
	bg_cursorline = "#2a2a2a",
	fg = "#d4d4d4",
	fg_dim = "#808080",
	gutter = "#6e7681",
	comment = "#6a9955",
	string = "#B5E48C", -- soft green
	number = "#d1b4fb", -- soft purple
	keyword = "#FF7EB6", -- ALL keywords: const, let, function, async, import, export, return, await…
	control = "#FF7EB6", -- import, from, export, return, await, if, else, for
	func = "#8FB4FF", -- functions & methods (teal)
	type = "#8FB4FF", -- classes, types, namespaces, JSX components
	variable = "#9cdcfe", -- variables, parameters, properties
	import = "#7FDBEC", -- imported bindings (see after/queries/ecma/highlights.scm)
	constant = "#d4d4d4", -- booleans, builtin constants
	operator = "#d4d4d4",
	escape = "#d7ba7d",
	regex = "#d16969",
	error = "#f14c4c",
	warn = "#cca700",
	info = "#3794ff",
	hint = "#b0b0b0",
	add = "#d4d4d4",
	change = "#1b81a8",
	delete = "#f14c4c",
}

local bg = vim.g.transparent_enabled and "NONE" or c.bg
local bg_float = vim.g.transparent_enabled and "NONE" or c.bg_float
local bg_cursor = vim.g.transparent_enabled and "NONE" or c.bg_cursorline

-- Editor
hi("Normal", { fg = c.fg, bg = bg })
hi("NormalFloat", { fg = c.fg, bg = bg_float })
hi("FloatBorder", { fg = "#454545", bg = bg_float })
hi("CursorLine", { bg = bg_cursor })
hi("CursorLineNr", { fg = "#cccccc" })
hi("LineNr", { fg = c.gutter })
hi("Visual", { bg = c.bg_sel })
hi("Search", { bg = "#613214" })
hi("IncSearch", { fg = c.bg, bg = "#f5c542" })
hi("CursorColumn", { bg = bg_cursor })
hi("ColorColumn", { bg = c.bg_cursorline })
hi("SignColumn", { fg = c.gutter, bg = bg })
hi("EndOfBuffer", { fg = bg == "NONE" and "NONE" or c.bg })
hi("MatchParen", { fg = "#f5c542", bold = true })
hi("NonText", { fg = "#3b3b3b" })
hi("SpecialKey", { fg = "#3b3b3b" })
hi("Whitespace", { fg = "#3b3b3b" })
hi("Folded", { fg = c.fg_dim, bg = c.bg_float })
hi("FoldColumn", { fg = c.gutter, bg = bg })
hi("Conceal", { fg = c.fg_dim })
hi("Directory", { fg = c.keyword })
hi("Title", { fg = c.keyword, bold = true })
hi("ErrorMsg", { fg = c.error })
hi("WarningMsg", { fg = c.warn })
hi("MoreMsg", { fg = c.type })
hi("ModeMsg", { fg = c.fg })
hi("Question", { fg = c.type })
hi("WildMenu", { fg = c.bg, bg = c.keyword })

-- Syntax
hi("Comment", { fg = c.comment, italic = true })
hi("Constant", { fg = c.constant })
hi("String", { fg = c.string })
hi("Character", { fg = c.string })
hi("Number", { fg = c.number })
hi("Boolean", { fg = c.constant })
hi("Float", { fg = c.number })

hi("Identifier", { fg = c.variable })
hi("Function", { fg = c.func })

hi("Statement", { fg = c.control })
hi("Conditional", { fg = c.control })
hi("Repeat", { fg = c.control })
hi("Label", { fg = c.control })
hi("Operator", { fg = c.operator })
hi("Keyword", { fg = c.keyword })
hi("Exception", { fg = c.control })

hi("PreProc", { fg = c.control })
hi("Include", { fg = c.control })
hi("Define", { fg = c.control })
hi("Macro", { fg = c.control })
hi("PreCondit", { fg = c.control })

hi("Type", { fg = c.type })
hi("StorageClass", { fg = c.keyword })
hi("Structure", { fg = c.type })
hi("Typedef", { fg = c.type })

hi("Special", { fg = c.escape })
hi("SpecialChar", { fg = c.escape })
hi("Tag", { fg = c.type })
hi("Delimiter", { fg = c.operator })
hi("SpecialComment", { fg = c.comment })
hi("Debug", { fg = c.error })

hi("Underlined", { fg = c.keyword, underline = true })
hi("Error", { fg = c.error })
hi("Todo", { fg = c.bg, bg = c.warn, bold = true })

-- Treesitter
hi("@variable", { fg = c.variable })
hi("@variable.builtin", { fg = "#ffffff" }) -- console, window, document, this…
hi("@variable.parameter", { fg = c.variable })
hi("@variable.import", { fg = c.import })
hi("@variable.member", { fg = c.variable })

hi("@constant", { fg = c.constant })
hi("@constant.builtin", { fg = c.constant })
hi("@constant.macro", { fg = c.constant })

hi("@module", { fg = c.type })
hi("@module.builtin", { fg = c.type })
hi("@namespace", { fg = c.type })
hi("@label", { fg = c.control })

hi("@string", { fg = c.string })
hi("@string.escape", { fg = c.escape })
hi("@string.regexp", { fg = c.regex })
hi("@string.special", { fg = c.escape })

hi("@character", { fg = c.string })
hi("@number", { fg = c.number })
hi("@boolean", { fg = c.constant })
hi("@float", { fg = c.number })

hi("@function", { fg = c.func })
hi("@function.builtin", { fg = c.func })
hi("@function.call", { fg = c.func })
hi("@function.macro", { fg = c.func })
hi("@function.method", { fg = c.func })
hi("@function.method.call", { fg = c.func })

hi("@constructor", { fg = c.type })
hi("@operator", { fg = c.operator })

hi("@keyword", { fg = c.keyword })
hi("@keyword.coroutine", { fg = c.control })
hi("@keyword.function", { fg = c.keyword })
hi("@keyword.operator", { fg = c.control })
hi("@keyword.import", { fg = c.control })
hi("@keyword.type", { fg = c.keyword })
hi("@keyword.modifier", { fg = c.keyword })
hi("@keyword.repeat", { fg = c.control })
hi("@keyword.return", { fg = c.control })
hi("@keyword.exception", { fg = c.control })
hi("@keyword.conditional", { fg = c.control })

hi("@punctuation.delimiter", { fg = c.operator })
hi("@punctuation.bracket", { fg = c.operator })
hi("@punctuation.special", { fg = c.control })

hi("@comment", { fg = c.comment, italic = true })

hi("@type", { fg = c.type })
hi("@type.builtin", { fg = c.type })
hi("@type.definition", { fg = c.type })
hi("@type.qualifier", { fg = c.keyword })

hi("@attribute", { fg = c.func })
hi("@property", { fg = c.variable })

hi("@tag", { fg = c.type })
hi("@tag.attribute", { fg = c.variable })
hi("@tag.delimiter", { fg = c.fg_dim })

-- LSP Semantic tokens
hi("@lsp.type.class", { fg = c.type })
hi("@lsp.type.decorator", { fg = c.func })
hi("@lsp.type.enum", { fg = c.type })
hi("@lsp.type.enumMember", { fg = c.constant })
hi("@lsp.type.function", { fg = c.func })
hi("@lsp.type.interface", { fg = c.type })
hi("@lsp.type.macro", { fg = c.keyword })
hi("@lsp.type.method", { fg = c.func })
hi("@lsp.type.namespace", { fg = c.type })
hi("@lsp.type.parameter", { fg = c.variable })
hi("@lsp.type.property", { fg = c.variable })
hi("@lsp.type.struct", { fg = c.type })
hi("@lsp.type.type", { fg = c.type })
hi("@lsp.type.typeParameter", { fg = c.type })
hi("@lsp.type.variable", { fg = c.variable })

hi("@lsp.typemod.variable.readonly", { fg = c.constant })
hi("@lsp.typemod.variable.defaultLibrary", { fg = "#ffffff" }) -- console, window, process…
hi("@lsp.typemod.variable.readonly.defaultLibrary", { fg = "#ffffff" })
hi("@lsp.typemod.property.readonly", { fg = c.variable })
hi("@lsp.typemod.function.defaultLibrary", { fg = c.func })
hi("@lsp.typemod.class.defaultLibrary", { fg = c.type })

-- Diagnostics
hi("DiagnosticError", { fg = c.error })
hi("DiagnosticWarn", { fg = c.warn })
hi("DiagnosticInfo", { fg = c.info })
hi("DiagnosticHint", { fg = c.hint })

hi("DiagnosticUnderlineError", { undercurl = true, sp = c.error })
hi("DiagnosticUnderlineWarn", { undercurl = true, sp = c.warn })
hi("DiagnosticUnderlineInfo", { undercurl = true, sp = c.info })
hi("DiagnosticUnderlineHint", { undercurl = true, sp = c.hint })

hi("DiagnosticVirtualTextError", { fg = c.error })
hi("DiagnosticVirtualTextWarn", { fg = c.warn })
hi("DiagnosticVirtualTextInfo", { fg = c.info })
hi("DiagnosticVirtualTextHint", { fg = c.hint })

hi("LspReferenceText", { bg = "#2a2d2e" })
hi("LspReferenceRead", { bg = "#2a2d2e" })
hi("LspReferenceWrite", { bg = "#2a2d2e" })

-- Git
hi("GitSignsAdd", { fg = c.add })
hi("GitSignsChange", { fg = c.change })
hi("GitSignsDelete", { fg = c.delete })
hi("DiffAdd", { bg = "#1e2a1e" })
hi("DiffChange", { bg = "#1a2a30" })
hi("DiffDelete", { bg = "#2a1a1a" })
hi("DiffText", { bg = "#2a3a40" })

-- UI elements
hi("Pmenu", { fg = c.fg, bg = c.bg_float })
hi("PmenuSel", { fg = "#ffffff", bg = "#04395e" })
hi("PmenuSbar", { bg = "#3b3b3b" })
hi("PmenuThumb", { bg = "#555555" })

hi("TabLine", { fg = c.fg_dim, bg = c.bg_alt })
hi("TabLineFill", { bg = bg })
hi("TabLineSel", { fg = c.fg, bg = bg })

hi("StatusLine", { fg = c.fg, bg = bg })
hi("StatusLineNC", { fg = c.fg_dim, bg = bg })

hi("WinSeparator", { fg = "#454545" })
hi("VertSplit", { fg = "#454545" })

-- Telescope
hi("TelescopeBorder", { fg = "#454545" })
hi("TelescopePromptBorder", { fg = "#454545" })
hi("TelescopeResultsBorder", { fg = "#454545" })
hi("TelescopePreviewBorder", { fg = "#454545" })
hi("TelescopeSelection", { bg = "#2a2d2e" })
hi("TelescopeMatching", { fg = "#f5c542", bold = true })
hi("TelescopeNormal", { fg = c.fg, bg = bg })
hi("TelescopePromptNormal", { fg = c.fg, bg = bg })
hi("TelescopeResultsNormal", { fg = c.fg, bg = bg })
hi("TelescopePreviewNormal", { fg = c.fg, bg = bg })

-- WhichKey
hi("WhichKey", { fg = c.keyword })
hi("WhichKeyGroup", { fg = c.type })
hi("WhichKeyDesc", { fg = c.fg })
hi("WhichKeySeparator", { fg = "#454545" })

-- Trouble
hi("TroubleNormal", { fg = c.fg, bg = bg })

-- Dashboard
hi("SnacksDashboardHeader", { fg = c.keyword })
hi("SnacksDashboardFooter", { fg = c.fg_dim })
hi("SnacksDashboardKey", { fg = c.control })
hi("SnacksDashboardDesc", { fg = c.fg })
hi("SnacksDashboardIcon", { fg = c.type })

-- Indent guides
hi("IblIndent", { fg = "#3b3b3b" })
hi("IblScope", { fg = "#606060" })

-- Cmp
hi("CmpItemAbbrMatch", { fg = "#f5c542", bold = true })
hi("CmpItemAbbrMatchFuzzy", { fg = "#f5c542", bold = true })
hi("CmpItemKindFunction", { fg = c.func })
hi("CmpItemKindMethod", { fg = c.func })
hi("CmpItemKindVariable", { fg = c.variable })
hi("CmpItemKindKeyword", { fg = c.keyword })
hi("CmpItemKindText", { fg = c.fg })
hi("CmpItemKindClass", { fg = c.type })
hi("CmpItemKindInterface", { fg = c.type })
hi("CmpItemKindModule", { fg = c.type })
hi("CmpItemKindProperty", { fg = c.variable })
hi("CmpItemKindField", { fg = c.variable })
hi("CmpItemKindConstant", { fg = c.constant })
hi("CmpItemKindSnippet", { fg = c.string })
hi("CmpItemKindConstructor", { fg = c.type })
hi("CmpItemKindEnum", { fg = c.type })
hi("CmpItemKindEnumMember", { fg = c.constant })
hi("CmpItemKindStruct", { fg = c.type })
hi("CmpItemKindEvent", { fg = c.func })
hi("CmpItemKindOperator", { fg = c.operator })
hi("CmpItemKindTypeParameter", { fg = c.type })
hi("CmpItemKindUnit", { fg = c.constant })
hi("CmpItemKindValue", { fg = c.number })
hi("CmpItemKindFile", { fg = c.fg })
hi("CmpItemKindFolder", { fg = c.fg })
hi("CmpItemKindReference", { fg = c.variable })
hi("CmpItemKindColor", { fg = c.string })
