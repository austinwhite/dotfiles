local augroup = vim.api.nvim_create_augroup("UserAutoCommands", { clear = true })

local function apply_float_highlights()
  -- Cursor owns its UI highlights, including borders and separators.
  if vim.g.colors_name == "cursor" then
    return
  end
  local normal_float = vim.api.nvim_get_hl(0, { name = "NormalFloat" })

  vim.api.nvim_set_hl(0, "WinSeparator", { fg = normal_float.fg })

  for _, group in ipairs({
    "TelescopeNormal",
    "TelescopeBorder",
    "TelescopePromptNormal",
    "TelescopeResultsNormal",
    "TelescopeResultsBorder",
    "TelescopePreviewNormal",
    "TelescopePreviewBorder",
    "LazyNormal",
  }) do
    vim.api.nvim_set_hl(0, group, { fg = normal_float.fg, bg = normal_float.bg })
  end

  local accent = vim.api.nvim_get_hl(0, { name = "Title" })
  vim.api.nvim_set_hl(0, "TelescopePromptBorder", { fg = accent.fg, bg = normal_float.bg })
end

apply_float_highlights()

vim.api.nvim_create_autocmd("ColorScheme", {
  group = augroup,
  desc = "Keep floating UI highlights consistent",
  callback = apply_float_highlights,
})

local function transparent_background()
  -- Let the terminal supply the background without changing the shared theme.
  for _, group in ipairs({
    "Normal",
    "NormalNC",
    "LineNr",
    "CursorLineNr",
    "SignColumn",
    "FoldColumn",
    "WinSeparator",
    "DiagnosticSignError",
    "DiagnosticSignWarn",
    "DiagnosticSignInfo",
    "DiagnosticSignHint",
    "DiagnosticSignOk",
  }) do
    local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
    hl.bg = nil
    hl.ctermbg = nil
    vim.api.nvim_set_hl(0, group, hl)
  end
end

vim.api.nvim_create_autocmd("ColorScheme", {
  group = augroup,
  desc = "Use the terminal background for editor windows and gutters",
  callback = transparent_background,
})

transparent_background()

require("core.float-background").setup()

vim.api.nvim_create_autocmd("TextYankPost", {
  group = augroup,
  desc = "Highlight yanked text",
  pattern = "*",
  callback = function()
    vim.highlight.on_yank({
      higroup = "IncSearch",
      timeout = 200,
      priority = 250,
      on_macro = true,
      on_visual = true,
      operator = nil,
    })
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  group = augroup,
  desc = "Enable spell checking for prose-like files",
  pattern = { "gitcommit", "markdown", "text" },
  callback = function()
    vim.opt_local.spell = true
  end,
})
