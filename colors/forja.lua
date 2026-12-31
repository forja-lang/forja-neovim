vim.cmd("hi clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end
vim.o.background = "dark"
vim.g.colors_name = "forja"

local c = {
  bg = "#080607",
  surface = "#120f10",
  fg = "#f5ede8",
  muted = "#b0a09a",
  keyword = "#ff8c69",
  type = "#82b1ff",
  fn = "#ffd666",
  string = "#a3e68f",
  number = "#ffb74d",
  comment = "#8e807a",
  operator = "#b0a09a",
  red = "#ff8c69",
  green = "#a3e68f",
  blue = "#82b1ff",
}

local function hi(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

hi("Normal", { fg = c.fg, bg = c.bg })
hi("Cursor", { fg = c.bg, bg = c.keyword })
hi("CursorLine", { bg = c.surface })
hi("Visual", { bg = "#3a2528" })
hi("LineNr", { fg = c.comment })
hi("CursorLineNr", { fg = c.fg, bold = true })
hi("SignColumn", { bg = c.bg })
hi("StatusLine", { fg = c.fg, bg = c.surface })
hi("StatusLineNC", { fg = c.muted, bg = c.surface })
hi("VertSplit", { fg = "#2d2325", bg = c.bg })
hi("Pmenu", { fg = c.fg, bg = c.surface })
hi("PmenuSel", { fg = c.bg, bg = c.keyword })

hi("ForjaKeyword", { fg = c.keyword, bold = true })
hi("ForjaBoolean", { fg = c.keyword, bold = true })
hi("ForjaType", { fg = c.type })
hi("ForjaBuiltin", { fg = c.fn })
hi("ForjaFunction", { fg = c.fn })
hi("ForjaString", { fg = c.string })
hi("ForjaNumber", { fg = c.number })
hi("ForjaComment", { fg = c.comment, italic = true })
hi("ForjaOperator", { fg = c.operator })
hi("ForjaPunctuation", { fg = c.operator })

hi("Comment", { fg = c.comment, italic = true })
hi("Keyword", { fg = c.keyword, bold = true })
hi("Type", { fg = c.type })
hi("Function", { fg = c.fn })
hi("String", { fg = c.string })
hi("Number", { fg = c.number })
hi("Operator", { fg = c.operator })
hi("Delimiter", { fg = c.operator })
hi("DiagnosticError", { fg = c.red })
hi("DiagnosticWarn", { fg = c.number })
hi("DiagnosticInfo", { fg = c.type })
hi("DiagnosticHint", { fg = c.muted })
