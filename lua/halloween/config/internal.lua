-- Halloween: edit the colors table below to customize this local theme.
local M = {}

---@class VagueColorscheme.InternalConfig
local DEFAULT_SETTINGS = {

  ---@type boolean
  transparent = false,
  ---@type boolean
  bold = true,
  ---@type boolean
  italic = true,

  ---@param highlights table<string, vim.api.keyset.highlight>
  ---@param colors VagueColorscheme.InternalConfig.colors
  on_highlights = function(hl, c)
    hl.NormalNC = { fg = c.fg, bg = c.bg }
    hl.SignColumn = { fg = c.fg, bg = c.bg }
    hl.EndOfBuffer = { fg = c.line, bg = c.bg }
    hl.FloatBorder = { fg = c.floatBorder, bg = c.inactiveBg }
    hl.CursorLineNr = { fg = c.number, bold = true }
    hl.IncSearch = { fg = c.bg, bg = c.string }
    hl.CurSearch = { fg = c.bg, bg = c.number, bold = true }
    hl.PmenuSel = { fg = c.fg, bg = c.visual, bold = true }
    hl.StatusLineNC = { fg = c.comment, bg = c.inactiveBg }
    hl.TabLineFill = { bg = c.bg }
    hl.TabLineSel = { fg = c.string, bg = c.visual, bold = true }
    hl.DiffAdd = { bg = '#20291e' }
    hl.DiffChange = { bg = '#302035' }
    hl.DiffDelete = { bg = '#351b29' }
    hl.DiffText = { bg = '#50335b', bold = true }
    hl.GitSignsDelete = { fg = '#a24752' }
  end,

  ---@class VagueColorscheme.InternalConfig.colors
  colors = {
    ---@type string
    bg = '#120d18',
    ---@type string
    inactiveBg = '#19111f',
    ---@type string
    fg = '#e6d8e7',
    ---@type string
    floatBorder = '#80548c',
    ---@type string
    line = '#24182e',
    ---@type string
    comment = '#917b97',
    ---@type string
    builtin = '#b09abd',
    ---@type string
    func = '#cf697c',
    ---@type string
    string = '#ff9d6c',
    ---@type string
    number = '#ff7e3d',
    ---@type string
    property = '#bfafc9',
    ---@type string
    constant = '#ac8cbb',
    ---@type string
    parameter = '#b093af',
    ---@type string
    visual = '#50335b',
    ---@type string
    error = '#df6078',
    ---@type string
    warning = '#ff9d6c',
    ---@type string
    hint = '#a28ab9',
    ---@type string
    operator = '#a887ad',
    ---@type string
    keyword = '#a17ab4',
    -- Deep crimson for control flow, distinct from rose functions/errors.
    controlFlow = '#c45363',
    ---@type string
    type = '#b99ab8',
    ---@type string
    search = '#41115f',
    ---@type string
    plus = '#b6bf91',
    ---@type string
    delta = '#ff7e3d',
  },
}

M._DEFAULT_SETTINGS = DEFAULT_SETTINGS
M.current = M._DEFAULT_SETTINGS

local opts = type(vim.g.halloween_colorscheme) == 'function' and vim.g.halloween_colorscheme() or vim.g.halloween_colorscheme or {}

---@param user_opts VagueColorscheme.Config
M.set = function(user_opts)
  M.current = vim.tbl_deep_extend('force', vim.deepcopy(M.current), user_opts or opts)
end

return M
