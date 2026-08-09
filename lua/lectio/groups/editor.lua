local M = {}

---@param p table palette
---@param config table
---@param util table
function M.get(p, config, util)
  local is_light = vim.o.background == "light"
  -- Blend alphas tuned per mode: light backgrounds need gentler tints.
  local a = is_light and 0.12 or 0.18

  return {
    Normal = { fg = p.fg0, bg = config.transparent and nil or p.bg0 },
    NormalNC = { link = "Normal" },
    NormalFloat = { fg = p.fg0, bg = p.bg1 },
    FloatBorder = { fg = p.bg3, bg = p.bg1 },
    FloatTitle = { fg = p.sun, bg = p.bg1, bold = true },

    Cursor = { fg = p.bg0, bg = p.fg0 },
    CursorLine = { bg = p.bg1 },
    CursorColumn = { link = "CursorLine" },
    ColorColumn = { bg = p.bg1 },
    CursorLineNr = { fg = p.sun, bold = true },
    LineNr = { fg = p.fg2 },
    SignColumn = { fg = p.fg2 },
    FoldColumn = { fg = p.fg2 },
    Folded = { fg = p.comment, bg = p.bg1 },

    Visual = { bg = util.blend(p.cloud, p.bg0, is_light and 0.25 or 0.30) },
    VisualNOS = { link = "Visual" },
    Search = { fg = p.bg0, bg = util.blend(p.sun, p.bg0, 0.75) },
    IncSearch = { fg = p.bg0, bg = p.sun },
    CurSearch = { link = "IncSearch" },
    Substitute = { fg = p.bg0, bg = p.ember },
    MatchParen = { fg = p.sun, bold = true, underline = true },

    Pmenu = { fg = p.fg0, bg = p.bg2 },
    PmenuSel = { fg = p.bg0, bg = p.sun },
    PmenuSbar = { bg = p.bg2 },
    PmenuThumb = { bg = p.bg3 },
    WildMenu = { link = "PmenuSel" },

    StatusLine = { fg = p.fg1, bg = p.bg1 },
    StatusLineNC = { fg = p.fg2, bg = p.bg1 },
    WinBar = { fg = p.fg1, bold = true },
    WinBarNC = { fg = p.fg2 },
    WinSeparator = { fg = p.bg3 },
    TabLine = { fg = p.fg2, bg = p.bg1 },
    TabLineSel = { fg = p.fg0, bg = p.bg0, bold = true },
    TabLineFill = { bg = p.bg1 },

    NonText = { fg = p.fg2 },
    Whitespace = { fg = util.blend(p.fg2, p.bg0, 0.6) },
    EndOfBuffer = { fg = p.bg0 },
    SpecialKey = { fg = p.fg2 },
    Conceal = { fg = p.comment },

    Directory = { fg = p.sky },
    Title = { fg = p.sun, bold = true },
    ErrorMsg = { fg = p.ember },
    WarningMsg = { fg = p.sun },
    ModeMsg = { fg = p.fg1, bold = true },
    MoreMsg = { fg = p.field, bold = true },
    Question = { fg = p.sky },
    QuickFixLine = { bg = util.blend(p.sky, p.bg0, a) },

    DiffAdd = { bg = util.blend(p.field, p.bg0, a) },
    DiffChange = { bg = util.blend(p.sky, p.bg0, a) },
    DiffDelete = { bg = util.blend(p.ember, p.bg0, a) },
    DiffText = { bg = util.blend(p.sky, p.bg0, a * 2) },

    SpellBad = { sp = p.ember, undercurl = true },
    SpellCap = { sp = p.sun, undercurl = true },
    SpellLocal = { sp = p.sky, undercurl = true },
    SpellRare = { sp = p.cloud, undercurl = true },

    DiagnosticError = { fg = p.ember },
    DiagnosticWarn = { fg = p.sun },
    DiagnosticInfo = { fg = p.sky },
    DiagnosticHint = { fg = p.comment },
    DiagnosticOk = { fg = p.field },
    DiagnosticUnderlineError = { sp = p.ember, undercurl = true },
    DiagnosticUnderlineWarn = { sp = p.sun, undercurl = true },
    DiagnosticUnderlineInfo = { sp = p.sky, undercurl = true },
    DiagnosticUnderlineHint = { sp = p.comment, undercurl = true },
    DiagnosticVirtualTextError = { fg = util.blend(p.ember, p.bg0, 0.7) },
    DiagnosticVirtualTextWarn = { fg = util.blend(p.sun, p.bg0, 0.7) },
    DiagnosticVirtualTextInfo = { fg = util.blend(p.sky, p.bg0, 0.7) },
    DiagnosticVirtualTextHint = { fg = util.blend(p.comment, p.bg0, 0.7) },
    DiagnosticSignError = { link = "DiagnosticError" },
    DiagnosticSignWarn = { link = "DiagnosticWarn" },
    DiagnosticSignInfo = { link = "DiagnosticInfo" },
    DiagnosticSignHint = { link = "DiagnosticHint" },
  }
end

return M
