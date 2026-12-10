require('simstyle').c_indent()

-- After pasting code generated with space indentation, hit <leader>rt to
-- rewrite the leading whitespace as tabs. Only indentation is touched, so
-- string literals and aligned trailing comments are left alone.
vim.keymap.set('n', '<leader>rt', function()
  require('simstyle').retab_leading()
end, { buffer = true, desc = 'Retab: leading spaces -> tabs (whole file)' })
