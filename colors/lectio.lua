-- Reload group modules so :colorscheme lectio picks up background changes.
for name in pairs(package.loaded) do
  if name:match("^lectio%.") then
    package.loaded[name] = nil
  end
end

require("lectio").load()
