-- Smoke test: load the colorscheme in both modes and sanity-check key groups.
-- Run: nvim --headless -l scripts/smoke.lua

vim.opt.runtimepath:prepend(vim.fn.getcwd())

local function check(mode, expected_normal_bg)
  vim.o.background = mode
  vim.cmd.colorscheme("lectio")
  assert(vim.g.colors_name == "lectio", "colors_name not set")

  local normal = vim.api.nvim_get_hl(0, { name = "Normal" })
  local got = string.format("#%06x", normal.bg)
  assert(got == expected_normal_bg,
    ("%s: Normal bg %s, expected %s"):format(mode, got, expected_normal_bg))

  for _, group in ipairs({ "Function", "String", "@keyword", "DiagnosticError", "TelescopeNormal", "PmenuSel" }) do
    local hl = vim.api.nvim_get_hl(0, { name = group })
    assert(next(hl) ~= nil, ("%s: group %s is empty"):format(mode, group))
  end
  print(mode .. " mode OK (Normal bg " .. got .. ")")
end

check("dark", "#1d221c")
check("light", "#f6f1e7")
check("dark", "#1d221c") -- and back again
print("smoke test passed")
