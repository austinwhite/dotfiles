local M = {}

function M.setup()
  local group = vim.api.nvim_create_augroup("TerminalFloatBackground", { clear = true })
  -- Mix 6% white into the terminal background. Keep this outside the shared theme.
  local lightness = 0.03
  local background
  local groups = {
    "NormalFloat", "FloatBorder", "FloatTitle", "FloatFooter",
    "Pmenu", "PmenuSbar",
    "TelescopeNormal", "TelescopeBorder", "TelescopeTitle",
    "TelescopePromptNormal", "TelescopePromptBorder", "TelescopePromptTitle",
    "TelescopeResultsNormal", "TelescopeResultsBorder", "TelescopeResultsTitle",
    "TelescopePreviewNormal", "TelescopePreviewBorder", "TelescopePreviewTitle",
    "LazyNormal", "MasonNormal",
    "BlinkCmpMenu", "BlinkCmpMenuBorder", "BlinkCmpDoc", "BlinkCmpDocBorder",
    "BlinkCmpSignatureHelp", "BlinkCmpSignatureHelpBorder",
  }

  local function apply()
    local normal = vim.api.nvim_get_hl(0, { name = "Normal", link = false })
    for _, name in ipairs(groups) do
      local hl = vim.api.nvim_get_hl(0, { name = name, link = false })
      -- Border glyphs occupy rectangular cells: filling those cells also paints
      -- outside rounded corners. Let the terminal show through the whole frame.
      if name:match("^Telescope") then
        hl.bg = normal.bg
      elseif name:match("Border$") or name:match("Title$") or name == "FloatFooter" then
        hl.bg = nil
      else
        hl.bg = background
      end
      hl.ctermbg = nil
      vim.api.nvim_set_hl(0, name, hl)
    end
  end

  local function receive(sequence)
    local r, g, b = sequence:match("^\027%]11;rgba?:(%x+)/(%x+)/(%x+)")
    if not r or #r > 4 or #g > 4 or #b > 4 then
      return
    end
    local function lighten(component)
      local value = tonumber(component, 16) / (16 ^ #component - 1) * 255
      return math.floor(value + (255 - value) * lightness + 0.5)
    end
    background = lighten(r) * 65536 + lighten(g) * 256 + lighten(b)
    apply()
  end

  local function query()
    -- Headless sessions have no terminal to query.
    for _, ui in ipairs(vim.api.nvim_list_uis()) do
      if ui.stdout_tty then
        vim.api.nvim_ui_send("\027]11;?\007")
        break
      end
    end
  end

  vim.api.nvim_create_autocmd("TermResponse", {
    group = group,
    desc = "Derive floating backgrounds from the terminal color",
    callback = function(ev)
      receive(ev.data.sequence)
    end,
  })
  vim.api.nvim_create_autocmd("ColorScheme", {
    group = group,
    callback = apply,
  })
  vim.api.nvim_create_autocmd({ "UIEnter", "FocusGained" }, {
    group = group,
    callback = query,
  })

  apply()
  receive(vim.v.termresponse or "")
  query()
end

return M
