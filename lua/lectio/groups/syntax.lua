local M = {}

---@param p table palette
---@param config table
function M.get(p, config, _)
  return {
    Comment = { fg = p.comment, italic = config.italics },

    Constant = { fg = p.afterglow },
    String = { fg = p.field },
    Character = { fg = p.field },
    Number = { fg = p.afterglow },
    Boolean = { fg = p.afterglow },
    Float = { fg = p.afterglow },

    Identifier = { fg = p.fg0 },
    Function = { fg = p.sun },

    Statement = { fg = p.cloud },
    Conditional = { fg = p.cloud },
    Repeat = { fg = p.cloud },
    Label = { fg = p.cloud },
    Operator = { fg = p.fg1 },
    Keyword = { fg = p.cloud },
    Exception = { fg = p.cloud },

    PreProc = { fg = p.cloud },
    Include = { fg = p.cloud },
    Define = { fg = p.cloud },
    Macro = { fg = p.afterglow },
    PreCondit = { fg = p.cloud },

    Type = { fg = p.sky },
    StorageClass = { fg = p.cloud },
    Structure = { fg = p.sky },
    Typedef = { fg = p.sky },

    Special = { fg = p.afterglow },
    SpecialChar = { fg = p.afterglow },
    Tag = { fg = p.sky },
    Delimiter = { fg = p.fg1 },
    SpecialComment = { fg = p.comment, bold = true },
    Debug = { fg = p.ember },

    Underlined = { underline = true },
    Bold = { bold = true },
    Italic = { italic = true },
    Ignore = { fg = p.fg2 },
    Error = { fg = p.ember },
    Todo = { fg = p.bg0, bg = p.sun, bold = true },

    Added = { fg = p.field },
    Changed = { fg = p.sky },
    Removed = { fg = p.ember },

    -- Built-in syntax extras
    diffAdded = { link = "Added" },
    diffChanged = { link = "Changed" },
    diffRemoved = { link = "Removed" },
    diffFile = { fg = p.sun, bold = true },
    diffLine = { fg = p.cloud },
    diffIndexLine = { fg = p.comment },

    healthSuccess = { fg = p.bg0, bg = p.field },
    healthWarning = { fg = p.bg0, bg = p.sun },
    healthError = { fg = p.bg0, bg = p.ember },
  }
end

return M
