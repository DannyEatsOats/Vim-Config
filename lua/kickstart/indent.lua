-- C/C++ indentation helpers.
--
-- There is deliberately NO BufWritePre hook here: rewriting indentation on save
-- reformats whole files that are already under review and buries the real diff
-- in whitespace churn. Normalising is manual -- use :Retab or <leader>rt when
-- you actually want it (see after/ftplugin/c.lua and cpp.lua).

-- Manual escape hatch, e.g. after pasting code generated with space indentation.
vim.api.nvim_create_user_command('Retab', function()
  require('simstyle').retab_leading()
end, { desc = 'Convert leading spaces to tabs using the buffer tabstop' })
