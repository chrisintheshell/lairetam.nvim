local M = {}

-- Blend a source color into the theme background for secondary UI surfaces.
local function blend(fg, bg, amount)
  local channels = {}
  for i = 2, 6, 2 do
    local a = tonumber(fg:sub(i, i + 1), 16)
    local b = tonumber(bg:sub(i, i + 1), 16)
    channels[#channels + 1] = math.floor(a * amount + b * (1 - amount) + 0.5)
  end
  return string.format("#%02x%02x%02x", unpack(channels))
end

function M.get(variant)
  local p = require("lairetam.palettes")[variant]
  assert(p, "Unknown Lairetam variant: " .. tostring(variant))
  return {
    bg = p.background,
    fg = p.foreground,
    cursor = p.cursor,
    cursor_text = p.cursor_text,
    selection_bg = p.selection_background,
    selection_fg = p.selection_foreground,
    red = p.ansi[1],
    green = p.ansi[2],
    yellow = p.ansi[3],
    blue = p.ansi[4],
    purple = p.ansi[5],
    cyan = p.ansi[6],
    muted = p.ansi[8],
    pink = p.ansi[9],
    sun = p.ansi[11],
    teal = p.ansi[14],
    orange = p.orange,
    surface = p.darker,
    elevated = p.cursorline,
    border = blend(p.foreground, p.background, 0.22),
    subtle = p.ansi[0],
    add = blend(p.ansi[2], p.background, 0.12),
    change = blend(p.ansi[4], p.background, 0.12),
    delete = blend(p.ansi[1], p.background, 0.12),
    diff_text = blend(p.ansi[4], p.background, 0.24),
    warning = blend(p.ansi[3], p.background, 0.12),
    info = blend(p.ansi[6], p.background, 0.12),
  }
end

return M
