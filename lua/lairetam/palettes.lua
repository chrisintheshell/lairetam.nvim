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
			[0] = "#455a64",
			"#ff8a80",
			"#5cf19e",
			"#ffd740",
			"#40c4ff",
			"#ea80fc",
			"#64fcda",
			"#eceff1",
			-- grey, pink, vibrant_green, sun, nord_blue, dark_purple, teal, fg
			"#546e7a",
			"#ffcdd2",
			"#b9f6ca",
			"#ffe57f",
			"#80d8ff",
			"#e1bee7",
			"#a7fdeb",
			"#fcffff",
		},
	},
}

return M
