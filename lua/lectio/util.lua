local M = {}

local function to_rgb(hex)
  return tonumber(hex:sub(2, 3), 16), tonumber(hex:sub(4, 5), 16), tonumber(hex:sub(6, 7), 16)
end

--- Blend `fg` toward `bg` by `alpha` (0 = pure bg, 1 = pure fg).
---@param fg string hex color
---@param bg string hex color
---@param alpha number 0..1
---@return string hex color
function M.blend(fg, bg, alpha)
  local fr, fg_, fb = to_rgb(fg)
  local br, bg_, bb = to_rgb(bg)
  local r = math.floor(br + (fr - br) * alpha + 0.5)
  local g = math.floor(bg_ + (fg_ - bg_) * alpha + 0.5)
  local b = math.floor(bb + (fb - bb) * alpha + 0.5)
  return string.format("#%02x%02x%02x", r, g, b)
end

--- Apply a table of highlight groups.
---@param groups table<string, vim.api.keyset.highlight>
function M.apply(groups)
  for name, attrs in pairs(groups) do
    vim.api.nvim_set_hl(0, name, attrs)
  end
end

return M
