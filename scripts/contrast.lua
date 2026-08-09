-- Verify WCAG contrast ratios for the lectio palettes.
-- Run: nvim -l scripts/contrast.lua

package.path = "lua/?.lua;" .. package.path
local palette = require("lectio.palette")

local function channel(c)
  c = c / 255
  return c <= 0.03928 and c / 12.92 or ((c + 0.055) / 1.055) ^ 2.4
end

local function luminance(hex)
  local r = channel(tonumber(hex:sub(2, 3), 16))
  local g = channel(tonumber(hex:sub(4, 5), 16))
  local b = channel(tonumber(hex:sub(6, 7), 16))
  return 0.2126 * r + 0.7152 * g + 0.0722 * b
end

local function ratio(fg, bg)
  local l1, l2 = luminance(fg), luminance(bg)
  if l1 < l2 then l1, l2 = l2, l1 end
  return (l1 + 0.05) / (l2 + 0.05)
end

-- role -> minimum required ratio against bg0
local requirements = {
  { "fg0", 4.5 },       -- main text: WCAG AA
  { "fg1", 4.5 },       -- operators/punctuation are still text
  { "comment", 4.0 },   -- secondary but must stay readable
  { "fg2", 2.0 },       -- line numbers: intentionally recessive
  { "sun", 3.0 },
  { "afterglow", 3.0 },
  { "sky", 3.0 },
  { "cloud", 3.0 },
  { "field", 3.0 },
  { "ember", 3.0 },
}

local failed = false
for _, mode in ipairs({ "dark", "light" }) do
  local p = palette[mode]
  print(("== %s (bg %s) =="):format(mode, p.bg0))
  for _, req in ipairs(requirements) do
    local name, min = req[1], req[2]
    local r = ratio(p[name], p.bg0)
    local ok = r >= min
    if not ok then failed = true end
    print(("%s %-11s %s  %5.2f:1  (min %.1f)"):format(ok and "PASS" or "FAIL", name, p[name], r, min))
  end
end

if failed then
  print("\ncontrast check FAILED")
  os.exit(1)
end
print("\nall contrast checks passed")
