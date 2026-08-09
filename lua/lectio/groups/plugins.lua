local M = {}

---@param p table palette
---@param config table
---@param util table
function M.get(p, config, util)
  local is_light = vim.o.background == "light"
  local a = is_light and 0.12 or 0.18

  return {
    -- gitsigns
    GitSignsAdd = { fg = p.field },
    GitSignsChange = { fg = p.sky },
    GitSignsDelete = { fg = p.ember },
    GitSignsCurrentLineBlame = { fg = p.fg2, italic = config.italics },

    -- telescope
    TelescopeNormal = { fg = p.fg0, bg = p.bg1 },
    TelescopeBorder = { fg = p.bg3, bg = p.bg1 },
    TelescopeTitle = { fg = p.sun, bold = true },
    TelescopePromptNormal = { fg = p.fg0, bg = p.bg2 },
    TelescopePromptBorder = { fg = p.bg3, bg = p.bg2 },
    TelescopePromptPrefix = { fg = p.sun },
    TelescopeSelection = { bg = p.bg2 },
    TelescopeSelectionCaret = { fg = p.sun, bg = p.bg2 },
    TelescopeMatching = { fg = p.sun, bold = true },

    -- nvim-cmp
    CmpItemAbbr = { fg = p.fg0 },
    CmpItemAbbrDeprecated = { fg = p.fg2, strikethrough = true },
    CmpItemAbbrMatch = { fg = p.sun, bold = true },
    CmpItemAbbrMatchFuzzy = { fg = p.sun },
    CmpItemMenu = { fg = p.comment },
    CmpItemKindFunction = { fg = p.sun },
    CmpItemKindMethod = { fg = p.sun },
    CmpItemKindConstructor = { fg = p.sky },
    CmpItemKindClass = { fg = p.sky },
    CmpItemKindInterface = { fg = p.sky },
    CmpItemKindStruct = { fg = p.sky },
    CmpItemKindModule = { fg = p.sky },
    CmpItemKindVariable = { fg = p.fg0 },
    CmpItemKindField = { fg = p.fg0 },
    CmpItemKindProperty = { fg = p.fg0 },
    CmpItemKindConstant = { fg = p.afterglow },
    CmpItemKindEnum = { fg = p.afterglow },
    CmpItemKindEnumMember = { fg = p.afterglow },
    CmpItemKindKeyword = { fg = p.cloud },
    CmpItemKindOperator = { fg = p.cloud },
    CmpItemKindText = { fg = p.comment },
    CmpItemKindSnippet = { fg = p.field },
    CmpItemKindFile = { fg = p.fg1 },
    CmpItemKindFolder = { fg = p.sky },
    CmpItemKindUnit = { fg = p.afterglow },
    CmpItemKindValue = { fg = p.afterglow },
    CmpItemKindColor = { fg = p.afterglow },
    CmpItemKindReference = { fg = p.sky },
    CmpItemKindEvent = { fg = p.cloud },
    CmpItemKindTypeParameter = { fg = p.sky },

    -- lazy.nvim
    LazyNormal = { fg = p.fg0, bg = p.bg1 },
    LazyButton = { fg = p.fg1, bg = p.bg2 },
    LazyButtonActive = { fg = p.bg0, bg = p.sun, bold = true },
    LazyH1 = { fg = p.bg0, bg = p.sun, bold = true },
    LazySpecial = { fg = p.sky },
    LazyProgressDone = { fg = p.sun },
    LazyProgressTodo = { fg = p.bg3 },

    -- which-key
    WhichKey = { fg = p.sun },
    WhichKeyGroup = { fg = p.sky },
    WhichKeyDesc = { fg = p.fg0 },
    WhichKeySeparator = { fg = p.fg2 },
    WhichKeyNormal = { bg = p.bg1 },

    -- indent-blankline
    IblIndent = { fg = util.blend(p.fg2, p.bg0, 0.5) },
    IblScope = { fg = p.fg2 },

    -- nvim-tree / neo-tree
    NvimTreeNormal = { fg = p.fg0, bg = p.bg1 },
    NvimTreeFolderIcon = { fg = p.sky },
    NvimTreeFolderName = { fg = p.sky },
    NvimTreeOpenedFolderName = { fg = p.sky, bold = true },
    NvimTreeRootFolder = { fg = p.cloud, bold = true },
    NvimTreeSpecialFile = { fg = p.sun },
    NvimTreeGitDirty = { fg = p.sky },
    NvimTreeGitNew = { fg = p.field },
    NvimTreeGitDeleted = { fg = p.ember },
    NeoTreeNormal = { fg = p.fg0, bg = p.bg1 },
    NeoTreeNormalNC = { link = "NeoTreeNormal" },
    NeoTreeDirectoryIcon = { fg = p.sky },
    NeoTreeDirectoryName = { fg = p.sky },
    NeoTreeRootName = { fg = p.cloud, bold = true },
    NeoTreeGitAdded = { fg = p.field },
    NeoTreeGitModified = { fg = p.sky },
    NeoTreeGitDeleted = { fg = p.ember },

    -- flash / leap
    FlashLabel = { fg = p.bg0, bg = p.sun, bold = true },
    FlashBackdrop = { fg = p.fg2 },
    LeapLabel = { fg = p.bg0, bg = p.sun, bold = true },
    LeapBackdrop = { fg = p.fg2 },

    -- trouble
    TroubleNormal = { fg = p.fg0, bg = p.bg1 },
    TroubleText = { fg = p.fg0 },
    TroubleCount = { fg = p.sun, bold = true },

    -- noice / notify
    NoiceCmdlinePopupBorder = { fg = p.bg3 },
    NoiceCmdlineIcon = { fg = p.sun },
    NotifyERRORBorder = { fg = p.ember },
    NotifyWARNBorder = { fg = p.sun },
    NotifyINFOBorder = { fg = p.sky },
    NotifyDEBUGBorder = { fg = p.comment },
    NotifyTRACEBorder = { fg = p.cloud },
    NotifyERRORIcon = { fg = p.ember },
    NotifyWARNIcon = { fg = p.sun },
    NotifyINFOIcon = { fg = p.sky },
    NotifyDEBUGIcon = { fg = p.comment },
    NotifyTRACEIcon = { fg = p.cloud },
    NotifyERRORTitle = { fg = p.ember, bold = true },
    NotifyWARNTitle = { fg = p.sun, bold = true },
    NotifyINFOTitle = { fg = p.sky, bold = true },
    NotifyDEBUGTitle = { fg = p.comment, bold = true },
    NotifyTRACETitle = { fg = p.cloud, bold = true },

    -- mini.nvim (commonly present alongside the above)
    MiniIndentscopeSymbol = { fg = p.fg2 },
    MiniStatuslineModeNormal = { fg = p.bg0, bg = p.cloud, bold = true },
    MiniStatuslineModeInsert = { fg = p.bg0, bg = p.field, bold = true },
    MiniStatuslineModeVisual = { fg = p.bg0, bg = p.sun, bold = true },
    MiniStatuslineModeReplace = { fg = p.bg0, bg = p.ember, bold = true },
    MiniStatuslineModeCommand = { fg = p.bg0, bg = p.afterglow, bold = true },

    -- illuminate / LSP references
    IlluminatedWordText = { bg = util.blend(p.cloud, p.bg0, a) },
    IlluminatedWordRead = { bg = util.blend(p.cloud, p.bg0, a) },
    IlluminatedWordWrite = { bg = util.blend(p.sun, p.bg0, a) },
    LspReferenceText = { bg = util.blend(p.cloud, p.bg0, a) },
    LspReferenceRead = { bg = util.blend(p.cloud, p.bg0, a) },
    LspReferenceWrite = { bg = util.blend(p.sun, p.bg0, a) },
    LspInlayHint = { fg = p.fg2, bg = util.blend(p.bg1, p.bg0, 0.5) },
  }
end

return M
