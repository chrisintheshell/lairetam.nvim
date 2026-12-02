local M = {}

function M.get(variant)
  local c = require("lairetam.colors").get(variant or "dark")
  local function mode(accent)
    return {
      a = { fg = c.bg, bg = accent, gui = "bold" },
      b = { fg = c.fg, bg = c.bg },
      c = { fg = c.fg, bg = c.bg },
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
      a = { fg = c.fg, bg = c.bg, gui = "bold" },
      b = { fg = c.fg, bg = c.bg },
      c = { fg = c.fg, bg = c.bg },
    },
  }
end

return M
