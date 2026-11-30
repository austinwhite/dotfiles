local c = require("cursor.palette")
local function mode(accent)
  return {
    a = { fg = c.bg, bg = accent, gui = "bold" },
    b = { fg = c.fg, bg = c.line },
    c = { fg = c.muted, bg = c.bg },
  }
end
return {
  normal = mode(c.blue),
  insert = mode(c.green),
  visual = mode(c.purple),
  replace = mode(c.red),
  command = mode(c.yellow),
  terminal = mode(c.cyan),
  inactive = {
    a = { fg = c.muted, bg = c.bg },
    b = { fg = c.muted, bg = c.bg },
    c = { fg = c.muted, bg = c.bg },
  },
}
