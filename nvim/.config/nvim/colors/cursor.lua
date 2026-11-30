-- Cursor Dark adapted for Neovim
vim.opt.background = "dark"
vim.opt.termguicolors = true
vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end
vim.g.colors_name = "cursor"

local c = require("cursor.palette")
local function hi(name, opts)
  vim.api.nvim_set_hl(0, name, opts)
end
local function link(name, target)
  hi(name, { link = target })
end

local groups = {
  Normal = { fg = c.fg, bg = c.bg },
  NormalNC = { fg = c.fg, bg = c.bg },
  NormalFloat = { fg = c.fg, bg = c.surface },
  FloatBorder = { fg = c.subtle, bg = c.surface },
  FloatTitle = { fg = c.white, bg = c.surface, bold = true },
  Cursor = { fg = c.bg, bg = c.white },
  CursorLine = { bg = c.line },
  CursorColumn = { bg = c.line },
  ColorColumn = { bg = c.surface },
  LineNr = { fg = c.subtle, bg = c.bg },
  CursorLineNr = { fg = c.white, bg = c.bg, bold = true },
  SignColumn = { bg = c.bg },
  FoldColumn = { fg = c.subtle, bg = c.bg },
  Folded = { fg = c.muted, bg = c.surface },
  NonText = { fg = c.subtle },
  Whitespace = { fg = c.border },
  EndOfBuffer = { fg = c.bg },
  WinSeparator = { fg = c.border, bg = c.bg },
  Visual = { bg = c.selection },
  Search = { fg = c.white, bg = c.search },
  IncSearch = { fg = c.bg, bg = c.yellow },
  MatchParen = { fg = c.bracket, bg = c.selection, bold = true },
  Pmenu = { fg = c.fg, bg = c.surface },
  PmenuSel = { fg = c.white, bg = c.selection },
  PmenuSbar = { bg = c.border },
  PmenuThumb = { bg = c.subtle },
  StatusLine = { fg = c.fg, bg = c.bg },
  StatusLineNC = { fg = c.muted, bg = c.bg },
  TabLine = { fg = c.muted, bg = c.bg },
  TabLineFill = { bg = c.bg },
  TabLineSel = { fg = c.white, bg = c.line, bold = true },
  WinBar = { fg = c.fg, bg = c.bg },
  WinBarNC = { fg = c.muted, bg = c.bg },
  Title = { fg = c.variable, bold = true },
  Directory = { fg = c.blue },
  Question = { fg = c.green },
  MoreMsg = { fg = c.green },
  ModeMsg = { fg = c.mint, bold = true },
  ErrorMsg = { fg = c.red },
  WarningMsg = { fg = c.yellow },
  Conceal = { fg = c.muted },
  SpecialKey = { fg = c.subtle },
  Comment = { fg = c.comment, italic = true },
  Constant = { fg = c.muted }, -- Lift the source's translucent white for readability.
  String = { fg = c.pink },
  Character = { fg = c.pink },
  Number = { fg = c.number },
  Boolean = { fg = c.muted },
  Identifier = { fg = c.variable },
  Function = { fg = c.peach }, -- Source's black definition override is unreadable on dark.
  Statement = { fg = c.mint },
  Operator = { fg = c.mint },
  Keyword = { fg = c.mint },
  PreProc = { fg = c.green },
  Type = { fg = c.blue },
  Special = { fg = c.variable },
  Delimiter = { fg = c.variable },
  Underlined = { fg = c.cyan, underline = true },
  Ignore = { fg = c.subtle },
  Error = { fg = c.red, underline = true },
  Todo = { fg = c.yellow, bold = true },
  Added = { fg = c.green },
  Changed = { fg = c.yellow },
  Removed = { fg = c.red },
  DiffAdd = { bg = "#253020" },
  DiffChange = { bg = "#302c20" },
  DiffDelete = { fg = c.red, bg = "#332326" },
  DiffText = { bg = "#48402a", bold = true },
  LspReferenceText = { bg = c.search },
  LspInlayHint = { fg = c.comment, bg = c.surface },
  LspSignatureActiveParameter = { fg = c.yellow, bold = true },
}
for name, opts in pairs(groups) do
  hi(name, opts)
end

local links = {
  lCursor = "Cursor",
  CursorIM = "Cursor",
  TermCursor = "Cursor",
  CursorLineSign = "SignColumn",
  CursorLineFold = "FoldColumn",
  VisualNOS = "Visual",
  CurSearch = "IncSearch",
  Substitute = "IncSearch",
  Float = "Number",
  Conditional = "Keyword",
  Repeat = "Keyword",
  Label = "Identifier",
  Exception = "Keyword",
  Include = "PreProc",
  Define = "PreProc",
  Macro = "PreProc",
  PreCondit = "PreProc",
  StorageClass = "Keyword",
  Structure = "Type",
  Typedef = "Type",
  SpecialChar = "Special",
  Tag = "Type",
  SpecialComment = "Comment",
  Debug = "Special",
  PmenuKind = "Type",
  PmenuKindSel = "PmenuSel",
  PmenuExtra = "Comment",
  PmenuExtraSel = "PmenuSel",
  PmenuMatch = "Function",
  PmenuMatchSel = "Function",
  LspReferenceRead = "LspReferenceText",
  LspReferenceWrite = "LspReferenceText",
  LspReferenceTarget = "LspReferenceText",
  SnippetTabstop = "Visual",
  IblIndent = "Whitespace",
  IblScope = "NonText",
  TelescopeNormal = "NormalFloat",
  TelescopePromptNormal = "NormalFloat",
  TelescopePromptBorder = "FloatBorder",
  TelescopeResultsNormal = "NormalFloat",
  TelescopeResultsBorder = "FloatBorder",
  TelescopePreviewNormal = "NormalFloat",
  TelescopePreviewBorder = "FloatBorder",
  TelescopeBorder = "FloatBorder",
  TelescopeTitle = "FloatTitle",
  TelescopeSelection = "PmenuSel",
  TelescopeMatching = "Function",
  TelescopePromptPrefix = "Keyword",
  TelescopeSelectionCaret = "Keyword",
  TelescopeMultiSelection = "Type",
  GitSignsAdd = "Added",
  GitSignsChange = "Changed",
  GitSignsDelete = "Removed",
  GitSignsAddLn = "DiffAdd",
  GitSignsChangeLn = "DiffChange",
  GitSignsDeleteLn = "DiffDelete",
  GitSignsCurrentLineBlame = "Comment",
  OilDir = "Directory",
  OilDirIcon = "Directory",
  OilFile = "Normal",
  OilLink = "Underlined",
  OilLinkTarget = "Comment",
  OilHidden = "Comment",
  TroubleNormal = "Normal",
  TroubleNormalNC = "NormalNC",
  TroubleCount = "Number",
  TroubleIndent = "Whitespace",
  TroubleText = "Normal",
  TroubleFile = "Identifier",
  BlinkCmpMenu = "Pmenu",
  BlinkCmpMenuBorder = "FloatBorder",
  BlinkCmpMenuSelection = "PmenuSel",
  BlinkCmpLabel = "Identifier",
  BlinkCmpLabelMatch = "Function",
  BlinkCmpLabelDeprecated = "DiagnosticDeprecated",
  BlinkCmpLabelDescription = "Comment",
  BlinkCmpLabelDetail = "Comment",
  BlinkCmpSource = "Comment",
  BlinkCmpKind = "Type",
  BlinkCmpDoc = "NormalFloat",
  BlinkCmpDocBorder = "FloatBorder",
  BlinkCmpSignatureHelp = "NormalFloat",
  BlinkCmpSignatureHelpBorder = "FloatBorder",
  BlinkCmpSignatureHelpActiveParameter = "LspSignatureActiveParameter",
  BlinkCmpGhostText = "Comment",
  LazyNormal = "NormalFloat",
  MasonNormal = "NormalFloat",
  ["@variable"] = "Identifier",
  ["@variable.member"] = "Identifier",
  ["@constant"] = "Constant",
  ["@constant.builtin"] = "Constant",
  ["@constant.macro"] = "PreProc",
  ["@module"] = "Type",
  ["@label"] = "Label",
  ["@string"] = "String",
  ["@string.escape"] = "SpecialChar",
  ["@string.special"] = "String",
  ["@string.special.symbol"] = "Identifier",
  ["@string.special.url"] = "Underlined",
  ["@character"] = "Character",
  ["@boolean"] = "Boolean",
  ["@number"] = "Number",
  ["@number.float"] = "Number",
  ["@type"] = "Type",
  ["@type.definition"] = "Type",
  ["@function"] = "Function",
  ["@function.builtin"] = "Function",
  ["@function.call"] = "Function",
  ["@function.method"] = "Function",
  ["@function.method.call"] = "Function",
  ["@function.macro"] = "PreProc",
  ["@constructor"] = "Function",
  ["@operator"] = "Operator",
  ["@keyword"] = "Keyword",
  ["@keyword.import"] = "PreProc",
  ["@keyword.directive"] = "PreProc",
  ["@punctuation.delimiter"] = "Delimiter",
  ["@punctuation.special"] = "Special",
  ["@comment"] = "Comment",
  ["@comment.documentation"] = "Comment",
  ["@comment.todo"] = "Todo",
  ["@comment.error"] = "DiagnosticError",
  ["@comment.warning"] = "DiagnosticWarn",
  ["@comment.note"] = "DiagnosticInfo",
  ["@markup.heading"] = "Title",
  ["@markup.raw"] = "String",
  ["@markup.link"] = "Underlined",
  ["@markup.link.url"] = "Underlined",
  ["@markup.list"] = "Delimiter",
  ["@diff.plus"] = "Added",
  ["@diff.minus"] = "Removed",
  ["@diff.delta"] = "Changed",
  ["@tag.delimiter"] = "Delimiter",
  ["@tag.attribute"] = "@attribute",
}
for name, target in pairs(links) do
  link(name, target)
end

local captures = {
  ["@attribute"] = { fg = c.purple, italic = true },
  ["@variable.parameter"] = { fg = c.yellow, italic = true },
  ["@variable.builtin"] = { fg = c.red, italic = true },
  ["@property"] = { fg = c.cyan },
  ["@type.builtin"] = { fg = c.cyan },
  ["@type.interface"] = { fg = c.blue, italic = true },
  ["@punctuation.bracket"] = { fg = c.bracket },
  ["@string.regexp"] = { fg = c.yellow },
  ["@tag"] = { fg = c.tag },
  ["@markup.strong"] = { fg = c.yellow, bold = true },
  ["@markup.italic"] = { fg = c.mint, italic = true },
  ["@markup.strikethrough"] = { strikethrough = true },
  ["@markup.underline"] = { underline = true },
}
for name, opts in pairs(captures) do
  hi(name, opts)
end

-- Keep semantic tokens consistent with Treesitter across language servers.
local semantic = {
  namespace = "@module",
  type = "@type",
  class = "@type",
  enum = "@constructor",
  interface = "@type.interface",
  struct = "@type",
  typeParameter = "@type",
  parameter = "@variable.parameter",
  variable = "@variable",
  property = "@property",
  enumMember = "@constructor",
  event = "@type",
  ["function"] = "@function",
  method = "@function.method",
  macro = "@function.macro",
  keyword = "@keyword",
  modifier = "@keyword",
  comment = "@comment",
  string = "@string",
  number = "@number",
  regexp = "@string.regexp",
  operator = "@operator",
  decorator = "@attribute",
}
for token, target in pairs(semantic) do
  link("@lsp.type." .. token, target)
end
link("@lsp.typemod.variable.defaultLibrary", "@variable.builtin")
link("@lsp.typemod.type.defaultLibrary", "@type.builtin")
hi("@lsp.mod.deprecated", { strikethrough = true })

for severity, color in pairs({ Error = c.red, Warn = c.yellow, Info = c.blue, Hint = c.cyan, Ok = c.green }) do
  hi("Diagnostic" .. severity, { fg = color })
  hi("DiagnosticSign" .. severity, { fg = color, bg = c.bg })
  hi("DiagnosticVirtualText" .. severity, { fg = color })
  hi("DiagnosticUnderline" .. severity, { sp = color, undercurl = true })
  link("DiagnosticFloating" .. severity, "Diagnostic" .. severity)
end
hi("DiagnosticUnnecessary", { fg = c.comment })
hi("DiagnosticDeprecated", { strikethrough = true })
for name, color in pairs({ Bad = c.red, Cap = c.yellow, Local = c.cyan, Rare = c.purple }) do
  hi("Spell" .. name, { sp = color, undercurl = true })
end
for kind, target in pairs({
  Function = "Function", Method = "Function", Constructor = "Function", Field = "@property",
  Variable = "Identifier", Class = "Type", Interface = "@type.interface", Module = "Type",
  Property = "@property", Unit = "Number", Value = "Constant", Enum = "Type",
  Keyword = "Keyword", Snippet = "Special", Color = "Special", File = "Identifier",
  Reference = "Underlined", Folder = "Directory", EnumMember = "Function",
  Constant = "Constant", Struct = "Type", Event = "Type", Operator = "Operator",
  TypeParameter = "Type", Text = "Identifier",
}) do
  link("BlinkCmpKind" .. kind, target)
end

local ansi = {
  c.border, c.red, c.green, c.yellow, c.blue, c.pink, c.cyan, c.fg,
  c.muted, "#dc929c", "#b9df8e", "#fad075", "#a0d0ff", "#f0a8e8", c.mint, c.white,
}
for index, color in ipairs(ansi) do
  vim.g["terminal_color_" .. (index - 1)] = color
end
