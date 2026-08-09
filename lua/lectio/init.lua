local M = {}

M.config = {
  transparent = false,
  italics = true, -- italic comments
  ---@type nil|fun(palette: table): table<string, vim.api.keyset.highlight>
  overrides = nil,
}

---@param opts table|nil
function M.setup(opts)
  M.config = vim.tbl_deep_extend("force", M.config, opts or {})
end

function M.load()
  if vim.g.colors_name then
    vim.cmd.highlight("clear")
  end
  vim.g.colors_name = "lectio"
  vim.o.termguicolors = true

  local palette = require("lectio.palette").get(vim.o.background)
  local util = require("lectio.util")
  local config = M.config

  for _, mod in ipairs({ "editor", "syntax", "treesitter", "plugins" }) do
    util.apply(require("lectio.groups." .. mod).get(palette, config, util))
  end

  if config.overrides then
    util.apply(config.overrides(palette))
  end
end

return M
