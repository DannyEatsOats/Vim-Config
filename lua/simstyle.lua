-- Indentation styles shared by filetype plugins.
--
-- kickstart/options.lua sets expandtab = true globally, which is right for Lua,
-- YAML and friends. The Lendurai C/C++ trees are tab-indented (see
-- sim_tracker/src/nodes/*.cpp), so a space-indented insertion shows up as a
-- formatting diff on every review. These helpers override that globally-set
-- option per buffer instead of changing it for everything.

local M = {}

-- C/C++ in this tree: a tab is one indent level, displayed 4 columns wide.
function M.c_indent()
  vim.bo.expandtab = false -- real tabs, not spaces
  vim.bo.tabstop = 4 -- a tab occupies 4 columns
  vim.bo.shiftwidth = 4 -- >>, <<, and autoindent move one level
  vim.bo.softtabstop = 0 -- <Tab> always inserts a real tab, never a mix
end

-- Makefile recipes are tab-delimited by definition.
function M.make_indent()
  vim.bo.expandtab = false
  vim.bo.tabstop = 8
  vim.bo.shiftwidth = 8
  vim.bo.softtabstop = 0
end

-- Rewrite leading whitespace as tabs, keeping any remainder as spaces.
--
-- Why not ':retab'? Without '!' it only rewrites whitespace runs that already
-- contain a tab, so pure-space indentation is left alone. With '!' it also
-- rewrites whitespace *inside* strings and after text, which can corrupt
-- string literals. This touches the indentation only: everything from the
-- first non-blank character onward is copied through verbatim.
function M.retab_leading()
  local ts = vim.bo.tabstop
  if ts <= 0 then
    return
  end

  local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
  local changed = false

  for i, line in ipairs(lines) do
    local lead, rest = line:match '^(%s*)(.*)$'
    if lead:find(' ', 1, true) then
      -- Walk the existing indentation to get its visual width, then re-emit it
      -- as whole tabs plus a space remainder.
      local col = 0
      for k = 1, #lead do
        col = (lead:byte(k) == 9) and (col + ts - (col % ts)) or (col + 1)
      end
      local new = string.rep('\t', math.floor(col / ts)) .. string.rep(' ', col % ts)
      if new ~= lead then
        lines[i] = new .. rest
        changed = true
      end
    end
  end

  if changed then
    vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
  end
end

return M
