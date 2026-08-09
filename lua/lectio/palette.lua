-- Lectio palette — single source of truth.
-- Every color is named for a part of the photograph: an amber sun setting
-- behind storm clouds over a hazy sky, a dark treeline, and a dusky field.

local M = {}

M.dark = {
  -- grounds
  bg0 = "#1d221c", -- treeline green-black
  bg1 = "#252b24", -- woods: cursorline, statusline
  bg2 = "#2e352c", -- woods+1: pmenu, floats
  bg3 = "#3a4437", -- woods+2: borders, fold column

  -- foregrounds
  fg0 = "#d7d3c6", -- sun-washed sky white
  fg1 = "#b1ae9f", -- dimmed: operators, punctuation
  fg2 = "#5d6556", -- twilight: line numbers, whitespace

  comment = "#79836f", -- distance: the far treeline

  -- accents
  sun        = "#dfa257", -- amber — the focal point
  afterglow  = "#d69a78", -- peach clouds
  sky        = "#8fb4c9", -- pale upper sky
  cloud = "#8497ab", -- slate storm clouds
  field      = "#94a878", -- grass green
  ember      = "#cf7060", -- clay red (invented; the photo has no red)
}

M.light = {
  -- grounds
  bg0 = "#f6f1e7", -- warm paper white
  bg1 = "#eee8db",
  bg2 = "#e5dfd0",
  bg3 = "#d8d1bf",

  -- foregrounds
  fg0 = "#3c443a", -- treeline green-charcoal
  fg1 = "#5c6457",
  fg2 = "#a3a08e",

  comment = "#6f7666", -- distance

  -- accents (darkened to hold contrast on paper)
  sun        = "#a06316",
  afterglow  = "#a5522f",
  sky        = "#3a6c8c",
  cloud = "#57697e",
  field      = "#54703c",
  ember      = "#b04b3c",
}

---@param background string "dark" | "light"
function M.get(background)
  return background == "light" and M.light or M.dark
end

return M
