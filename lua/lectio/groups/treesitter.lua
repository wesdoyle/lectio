local M = {}

---@param p table palette
---@param config table
function M.get(p, config, _)
  return {
    -- Identifiers
    ["@variable"] = { fg = p.fg0 },
    ["@variable.builtin"] = { fg = p.afterglow, italic = config.italics },
    ["@variable.parameter"] = { fg = p.fg0 },
    ["@variable.member"] = { fg = p.fg0 },

    ["@constant"] = { fg = p.afterglow },
    ["@constant.builtin"] = { fg = p.afterglow },
    ["@constant.macro"] = { fg = p.afterglow },

    ["@module"] = { fg = p.fg0 },
    ["@label"] = { fg = p.cloud },

    -- Literals
    ["@string"] = { link = "String" },
    ["@string.escape"] = { fg = p.afterglow },
    ["@string.regexp"] = { fg = p.afterglow },
    ["@string.special"] = { fg = p.afterglow },
    ["@string.special.url"] = { fg = p.sky, underline = true },
    ["@character"] = { link = "Character" },
    ["@number"] = { link = "Number" },
    ["@boolean"] = { link = "Boolean" },
    ["@number.float"] = { link = "Float" },

    -- Functions
    ["@function"] = { fg = p.sun },
    ["@function.builtin"] = { fg = p.sun },
    ["@function.macro"] = { fg = p.sun },
    ["@function.method"] = { fg = p.sun },
    ["@constructor"] = { fg = p.sky },
    ["@attribute"] = { fg = p.cloud },

    -- Keywords
    ["@keyword"] = { fg = p.cloud },
    ["@keyword.function"] = { fg = p.cloud },
    ["@keyword.operator"] = { fg = p.cloud },
    ["@keyword.return"] = { fg = p.cloud },
    ["@keyword.import"] = { fg = p.cloud },
    ["@keyword.exception"] = { fg = p.cloud },
    ["@operator"] = { fg = p.fg1 },

    -- Punctuation
    ["@punctuation.delimiter"] = { fg = p.fg1 },
    ["@punctuation.bracket"] = { fg = p.fg1 },
    ["@punctuation.special"] = { fg = p.cloud },

    -- Types
    ["@type"] = { fg = p.sky },
    ["@type.builtin"] = { fg = p.sky },
    ["@type.definition"] = { fg = p.sky },
    ["@property"] = { fg = p.fg0 },

    -- Comments
    ["@comment"] = { link = "Comment" },
    ["@comment.documentation"] = { fg = p.comment },
    ["@comment.error"] = { fg = p.bg0, bg = p.ember, bold = true },
    ["@comment.warning"] = { fg = p.bg0, bg = p.sun, bold = true },
    ["@comment.todo"] = { link = "Todo" },
    ["@comment.note"] = { fg = p.bg0, bg = p.sky, bold = true },

    -- Markup
    ["@markup.heading"] = { fg = p.sun, bold = true },
    ["@markup.strong"] = { bold = true },
    ["@markup.italic"] = { italic = true },
    ["@markup.strikethrough"] = { strikethrough = true },
    ["@markup.underline"] = { underline = true },
    ["@markup.quote"] = { fg = p.comment, italic = config.italics },
    ["@markup.math"] = { fg = p.sky },
    ["@markup.link"] = { fg = p.sky },
    ["@markup.link.url"] = { fg = p.sky, underline = true },
    ["@markup.link.label"] = { fg = p.sky },
    ["@markup.raw"] = { fg = p.field },
    ["@markup.raw.block"] = { fg = p.fg0 },
    ["@markup.list"] = { fg = p.cloud },
    ["@markup.list.checked"] = { fg = p.field },
    ["@markup.list.unchecked"] = { fg = p.comment },

    -- Tags
    ["@tag"] = { fg = p.sky },
    ["@tag.attribute"] = { fg = p.fg0 },
    ["@tag.delimiter"] = { fg = p.fg1 },

    -- Diff
    ["@diff.plus"] = { link = "Added" },
    ["@diff.minus"] = { link = "Removed" },
    ["@diff.delta"] = { link = "Changed" },

    -- LSP semantic tokens
    ["@lsp.type.class"] = { link = "@type" },
    ["@lsp.type.comment"] = {},
    ["@lsp.type.decorator"] = { link = "@attribute" },
    ["@lsp.type.enum"] = { link = "@type" },
    ["@lsp.type.enumMember"] = { link = "@constant" },
    ["@lsp.type.function"] = { link = "@function" },
    ["@lsp.type.interface"] = { link = "@type" },
    ["@lsp.type.macro"] = { link = "@function.macro" },
    ["@lsp.type.method"] = { link = "@function.method" },
    ["@lsp.type.namespace"] = { link = "@module" },
    ["@lsp.type.parameter"] = { link = "@variable.parameter" },
    ["@lsp.type.property"] = { link = "@property" },
    ["@lsp.type.struct"] = { link = "@type" },
    ["@lsp.type.type"] = { link = "@type" },
    ["@lsp.type.variable"] = {}, -- let treesitter decide
    ["@lsp.typemod.function.defaultLibrary"] = { link = "@function.builtin" },
    ["@lsp.typemod.variable.defaultLibrary"] = { link = "@variable.builtin" },
    ["@lsp.typemod.variable.readonly"] = { link = "@constant" },
  }
end

return M
