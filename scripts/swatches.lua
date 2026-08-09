-- Generate SVG swatch squares for the README palette table.
-- Run: nvim -l scripts/swatches.lua

package.path = "lua/?.lua;" .. package.path
local palette = require("lectio.palette")

local KEYS = {
  "bg0", "bg1", "bg2", "bg3",
  "fg0", "fg1", "comment", "fg2",
  "sun", "afterglow", "sky", "cloud", "field", "ember",
}

local SVG = '<svg xmlns="http://www.w3.org/2000/svg" width="14" height="14">'
  .. '<rect width="14" height="14" rx="3" fill="%s"/></svg>\n'

vim.fn.mkdir("assets/swatches", "p")
for _, mode in ipairs({ "dark", "light" }) do
  for _, key in ipairs(KEYS) do
    local path = ("assets/swatches/%s-%s.svg"):format(mode, key)
    local f = assert(io.open(path, "w"))
    f:write(SVG:format(palette[mode][key]))
    f:close()
  end
end
print("wrote " .. (#KEYS * 2) .. " swatches to assets/swatches/")
