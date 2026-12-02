-- Source: lairetam-nvim colors/lairetam.lua (dark only).
-- ANSI indices are zero-based and map Lairetam's named colors onto terminal slots.
local M = {
  dark = {
    background = "#263238", -- bg
    foreground = "#eceff1", -- fg
    cursor = "#eceff1",
    cursor_text = "#263238",
    selection_background = "#455a64", -- visual_bg
    selection_foreground = "#eceff1",
    cursorline = "#37474f", -- cursorline_bg
    darker = "#1e282c", -- darker_black
    orange = "#ffb74d",
    ansi = {
      -- dark_grey, red, green, yellow, blue, purple, cyan, fg
      [0] = "#546e7a", "#e57373", "#81c784", "#fff176",
      "#64b5f6", "#ba68c8", "#4dd0e1", "#eceff1",
      -- grey, pink, vibrant_green, sun, nord_blue, dark_purple, teal, fg
      "#607d8b", "#f06292", "#b9f6ca", "#ffd54f",
      "#1e88e5", "#9575cd", "#4db6ac", "#eceff1",
    },
  },
}

return M
