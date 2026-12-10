local curr_internal_conf = require("halloween.config.internal").current
local M = {}

M.set_highlights = function()
  local c = curr_internal_conf.colors
  vim.g.terminal_color_0 = c.line -- black
  vim.g.terminal_color_1 = c.error -- red
  vim.g.terminal_color_2 = c.plus -- green
  vim.g.terminal_color_3 = c.warning -- yellow
  vim.g.terminal_color_4 = c.keyword -- blue
  vim.g.terminal_color_5 = c.parameter -- purple
  vim.g.terminal_color_6 = c.constant -- cyan
  vim.g.terminal_color_7 = c.fg -- white
  vim.g.terminal_color_8 = c.comment -- gray
  vim.g.terminal_color_9 = "#e78294" -- red
  vim.g.terminal_color_10 = "#cad6a5" -- green
  vim.g.terminal_color_11 = "#ffc49c" -- yellow
  vim.g.terminal_color_12 = "#b69ac8" -- blue
  vim.g.terminal_color_13 = "#c3a2bc" -- purple
  vim.g.terminal_color_14 = "#c5acd2" -- cyan
  vim.g.terminal_color_15 = "#f5e9f5" -- white
end
return M
