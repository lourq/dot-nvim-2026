-- Custom colorscheme based on VSCode theme
vim.cmd("hi clear")
if vim.fn.exists("syntax_on") then
	vim.cmd("syntax reset")
end
vim.o.termguicolors = true
vim.g.colors_name = "custom"

-- Прозрачность (по умолчанию включена)
if vim.g.transparent_enabled == nil then
	vim.g.transparent_enabled = true
end

local hi = function(name, opts)
	vim.api.nvim_set_hl(0, name, opts)
end

local bg = vim.g.transparent_enabled and "NONE" or "#0f0f0f"
local bg_float = vim.g.transparent_enabled and "NONE" or "#1a1a1a"
local bg_cursor = vim.g.transparent_enabled and "NONE" or "#1a1a1a"

-- Editor
hi("Normal", { fg = "#ffffff", bg = bg })
hi("NormalFloat", { fg = "#ffffff", bg = bg_float })
hi("FloatBorder", { fg = "#444444", bg = bg_float })
hi("CursorLine", { bg = bg_cursor })
hi("CursorLineNr", { fg = "#f7a0d3" })
hi("LineNr", { fg = "#444444" })
hi("Visual", { bg = "#3d2a35" })
hi("Search", { fg = "#0f0f0f", bg = "#f7a0d3" })
hi("IncSearch", { fg = "#0f0f0f", bg = "#a27ae3" })
hi("CursorColumn", { bg = bg_cursor })
hi("ColorColumn", { bg = "#1a1a1a" })
hi("SignColumn", { fg = "#444444", bg = bg })
hi("EndOfBuffer", { fg = "#0f0f0f" })
hi("MatchParen", { fg = "#f7a0d3", bold = true })
hi("NonText", { fg = "#363636" })
hi("SpecialKey", { fg = "#363636" })
hi("Whitespace", { fg = "#363636" })
hi("Folded", { fg = "#808080", bg = "#1a1a1a" })
hi("FoldColumn", { fg = "#444444", bg = bg })
hi("Conceal", { fg = "#808080" })
hi("Directory", { fg = "#a27ae3" })
hi("Title", { fg = "#a27ae3", bold = true })
hi("ErrorMsg", { fg = "#f14c4c" })
hi("WarningMsg", { fg = "#cca700" })
hi("MoreMsg", { fg = "#7bedbb" })
hi("ModeMsg", { fg = "#ffffff" })
hi("Question", { fg = "#7bedbb" })
hi("WildMenu", { fg = "#0f0f0f", bg = "#f7a0d3" })

-- Syntax
hi("Comment", { fg = "#808080", italic = true })
hi("Constant", { fg = "#d1b4fb" })
hi("String", { fg = "#ffc9aa" })
hi("Character", { fg = "#ffc9aa" })
hi("Number", { fg = "#d1b4fb" })
hi("Boolean", { fg = "#d1b4fb" })
hi("Float", { fg = "#d1b4fb" })

hi("Identifier", { fg = "#c9d1d9" })
hi("Function", { fg = "#7bedbb" })

hi("Statement", { fg = "#f7a0d3" })
hi("Conditional", { fg = "#f7a0d3" })
hi("Repeat", { fg = "#f7a0d3" })
hi("Label", { fg = "#f7a0d3" })
hi("Operator", { fg = "#f7a0d3" })
hi("Keyword", { fg = "#f7a0d3" })
hi("Exception", { fg = "#f7a0d3" })

hi("PreProc", { fg = "#f7a0d3" })
hi("Include", { fg = "#f7a0d3" })
hi("Define", { fg = "#f7a0d3" })
hi("Macro", { fg = "#f7a0d3" })
hi("PreCondit", { fg = "#f7a0d3" })

hi("Type", { fg = "#a27ae3" })
hi("StorageClass", { fg = "#f7a0d3" })
hi("Structure", { fg = "#a27ae3" })
hi("Typedef", { fg = "#a27ae3" })

hi("Special", { fg = "#ff9068" })
hi("SpecialChar", { fg = "#ff9068" })
hi("Tag", { fg = "#ff9068" })
hi("Delimiter", { fg = "#c9d1d9" })
hi("SpecialComment", { fg = "#808080" })
hi("Debug", { fg = "#ffa198" })

hi("Underlined", { fg = "#a27ae3", underline = true })
hi("Error", { fg = "#ffa198" })
hi("Todo", { fg = "#0f0f0f", bg = "#f7a0d3", bold = true })

-- Treesitter
hi("@variable", { fg = "#c9d1d9" })
hi("@variable.builtin", { fg = "#a27ae3" })
hi("@variable.parameter", { fg = "#c9d1d9" })
hi("@variable.member", { fg = "#c9d1d9" })

hi("@constant", { fg = "#d1b4fb" })
hi("@constant.builtin", { fg = "#d1b4fb" })
hi("@constant.macro", { fg = "#d1b4fb" })

hi("@module", { fg = "#d1b4fb" })
hi("@module.builtin", { fg = "#d1b4fb" })
hi("@namespace", { fg = "#d1b4fb" })
hi("@label", { fg = "#a27ae3" })

hi("@string", { fg = "#ffc9aa" })
hi("@string.escape", { fg = "#ff9068" })
hi("@string.regexp", { fg = "#ffc9aa" })
hi("@string.special", { fg = "#ff9068" })

hi("@character", { fg = "#ffc9aa" })
hi("@number", { fg = "#d1b4fb" })
hi("@boolean", { fg = "#d1b4fb" })
hi("@float", { fg = "#d1b4fb" })

hi("@function", { fg = "#7bedbb" })
hi("@function.builtin", { fg = "#7bedbb" })
hi("@function.call", { fg = "#7bedbb" })
hi("@function.macro", { fg = "#7bedbb" })
hi("@function.method", { fg = "#7bedbb" })
hi("@function.method.call", { fg = "#7bedbb" })

hi("@constructor", { fg = "#7bedbb" })
hi("@operator", { fg = "#f7a0d3" })

hi("@keyword", { fg = "#f7a0d3" })
hi("@keyword.coroutine", { fg = "#f7a0d3" })
hi("@keyword.function", { fg = "#f7a0d3" })
hi("@keyword.operator", { fg = "#f7a0d3" })
hi("@keyword.import", { fg = "#f7a0d3" })
hi("@keyword.type", { fg = "#f7a0d3" })
hi("@keyword.modifier", { fg = "#f7a0d3" })
hi("@keyword.repeat", { fg = "#f7a0d3" })
hi("@keyword.return", { fg = "#f7a0d3" })
hi("@keyword.exception", { fg = "#f7a0d3" })
hi("@keyword.conditional", { fg = "#f7a0d3" })

hi("@punctuation.delimiter", { fg = "#c9d1d9" })
hi("@punctuation.bracket", { fg = "#c9d1d9" })
hi("@punctuation.special", { fg = "#f7a0d3" })

hi("@comment", { fg = "#808080", italic = true })

hi("@type", { fg = "#a27ae3" })
hi("@type.builtin", { fg = "#a27ae3" })
hi("@type.definition", { fg = "#a27ae3" })
hi("@type.qualifier", { fg = "#f7a0d3" })

hi("@attribute", { fg = "#d1b4fb" })
hi("@property", { fg = "#c9d1d9" })

hi("@tag", { fg = "#ff9068" })
hi("@tag.attribute", { fg = "#a27ae3" })
hi("@tag.delimiter", { fg = "#808080" })

-- LSP Semantic tokens
hi("@lsp.type.class", { fg = "#a27ae3" })
hi("@lsp.type.decorator", { fg = "#d1b4fb" })
hi("@lsp.type.enum", { fg = "#a27ae3" })
hi("@lsp.type.enumMember", { fg = "#d1b4fb" })
hi("@lsp.type.function", { fg = "#7bedbb" })
hi("@lsp.type.interface", { fg = "#a27ae3" })
hi("@lsp.type.macro", { fg = "#f7a0d3" })
hi("@lsp.type.method", { fg = "#7bedbb" })
hi("@lsp.type.namespace", { fg = "#d1b4fb" })
hi("@lsp.type.parameter", { fg = "#c9d1d9" })
hi("@lsp.type.property", { fg = "#c9d1d9" })
hi("@lsp.type.struct", { fg = "#a27ae3" })
hi("@lsp.type.type", { fg = "#a27ae3" })
hi("@lsp.type.typeParameter", { fg = "#a27ae3" })
hi("@lsp.type.variable", { fg = "#c9d1d9" })

hi("@lsp.typemod.variable.readonly", { fg = "#d1b4fb" })
hi("@lsp.typemod.variable.defaultLibrary", { fg = "#d1b4fb" })
hi("@lsp.typemod.property.readonly", { fg = "#d1b4fb" })
hi("@lsp.mod.readonly", { fg = "#d1b4fb" })
hi("@lsp.mod.defaultLibrary", { fg = "#d1b4fb" })

-- Diagnostics
hi("DiagnosticError", { fg = "#f14c4c" })
hi("DiagnosticWarn", { fg = "#cca700" })
hi("DiagnosticInfo", { fg = "#59a4f9" })
hi("DiagnosticHint", { fg = "#808080" })

hi("DiagnosticUnderlineError", { undercurl = true, sp = "#f14c4c" })
hi("DiagnosticUnderlineWarn", { undercurl = true, sp = "#cca700" })
hi("DiagnosticUnderlineInfo", { undercurl = true, sp = "#59a4f9" })
hi("DiagnosticUnderlineHint", { undercurl = true, sp = "#808080" })

hi("DiagnosticVirtualTextError", { fg = "#f14c4c" })
hi("DiagnosticVirtualTextWarn", { fg = "#cca700" })
hi("DiagnosticVirtualTextInfo", { fg = "#59a4f9" })
hi("DiagnosticVirtualTextHint", { fg = "#808080" })

hi("LspReferenceText", { bg = "#363636" })
hi("LspReferenceRead", { bg = "#363636" })
hi("LspReferenceWrite", { bg = "#363636" })

-- Git
hi("GitSignsAdd", { fg = "#487e02" })
hi("GitSignsChange", { fg = "#1b81a8" })
hi("GitSignsDelete", { fg = "#f14c4c" })
hi("DiffAdd", { bg = "#1e2a1e" })
hi("DiffChange", { bg = "#1a2a30" })
hi("DiffDelete", { bg = "#2a1a1a" })
hi("DiffText", { bg = "#2a3a40" })

-- UI elements
hi("Pmenu", { fg = "#ffffff", bg = "#1a1a1a" })
hi("PmenuSel", { fg = "#ffffff", bg = "#a27ae3" })
hi("PmenuSbar", { bg = "#363636" })
hi("PmenuThumb", { bg = "#555555" })

hi("TabLine", { fg = "#ffffff", bg = "#363636" })
hi("TabLineFill", { bg = bg })
hi("TabLineSel", { fg = "#a27ae3", bg = bg })

hi("StatusLine", { fg = "#ffffff", bg = bg })
hi("StatusLineNC", { fg = "#808080", bg = bg })

hi("WinSeparator", { fg = "#444444" })
hi("VertSplit", { fg = "#444444" })

-- Telescope
hi("TelescopeBorder", { fg = "#444444" })
hi("TelescopePromptBorder", { fg = "#444444" })
hi("TelescopeResultsBorder", { fg = "#444444" })
hi("TelescopePreviewBorder", { fg = "#444444" })
hi("TelescopeSelection", { bg = "#363636" })
hi("TelescopeMatching", { fg = "#f7a0d3", bold = true })
hi("TelescopeNormal", { fg = "#c9d1d9", bg = bg })
hi("TelescopePromptNormal", { fg = "#ffffff", bg = bg })
hi("TelescopeResultsNormal", { fg = "#c9d1d9", bg = bg })
hi("TelescopePreviewNormal", { fg = "#c9d1d9", bg = bg })

-- WhichKey
hi("WhichKey", { fg = "#a27ae3" })
hi("WhichKeyGroup", { fg = "#7bedbb" })
hi("WhichKeyDesc", { fg = "#c9d1d9" })
hi("WhichKeySeparator", { fg = "#444444" })

-- Trouble
hi("TroubleNormal", { fg = "#c9d1d9", bg = bg })

-- Dashboard
hi("SnacksDashboardHeader", { fg = "#a27ae3" })
hi("SnacksDashboardFooter", { fg = "#808080" })
hi("SnacksDashboardKey", { fg = "#f7a0d3" })
hi("SnacksDashboardDesc", { fg = "#c9d1d9" })
hi("SnacksDashboardIcon", { fg = "#a27ae3" })

-- Indent guides
hi("IblIndent", { fg = "#363636" })
hi("IblScope", { fg = "#a27ae3" })

-- Cmp
hi("CmpItemAbbrMatch", { fg = "#f7a0d3", bold = true })
hi("CmpItemAbbrMatchFuzzy", { fg = "#f7a0d3", bold = true })
hi("CmpItemKindFunction", { fg = "#7bedbb" })
hi("CmpItemKindMethod", { fg = "#7bedbb" })
hi("CmpItemKindVariable", { fg = "#c9d1d9" })
hi("CmpItemKindKeyword", { fg = "#f7a0d3" })
hi("CmpItemKindText", { fg = "#c9d1d9" })
hi("CmpItemKindClass", { fg = "#a27ae3" })
hi("CmpItemKindInterface", { fg = "#a27ae3" })
hi("CmpItemKindModule", { fg = "#d1b4fb" })
hi("CmpItemKindProperty", { fg = "#ff9068" })
hi("CmpItemKindField", { fg = "#ff9068" })
hi("CmpItemKindConstant", { fg = "#d1b4fb" })
hi("CmpItemKindSnippet", { fg = "#ffc9aa" })
hi("CmpItemKindConstructor", { fg = "#7bedbb" })
hi("CmpItemKindEnum", { fg = "#a27ae3" })
hi("CmpItemKindEnumMember", { fg = "#d1b4fb" })
hi("CmpItemKindStruct", { fg = "#a27ae3" })
hi("CmpItemKindEvent", { fg = "#ff9068" })
hi("CmpItemKindOperator", { fg = "#f7a0d3" })
hi("CmpItemKindTypeParameter", { fg = "#a27ae3" })
hi("CmpItemKindUnit", { fg = "#d1b4fb" })
hi("CmpItemKindValue", { fg = "#d1b4fb" })
hi("CmpItemKindFile", { fg = "#c9d1d9" })
hi("CmpItemKindFolder", { fg = "#c9d1d9" })
hi("CmpItemKindReference", { fg = "#f7a0d3" })
hi("CmpItemKindColor", { fg = "#ffc9aa" })
