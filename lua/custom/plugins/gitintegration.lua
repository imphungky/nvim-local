vim.pack.add {
  'https://github.com/lewis6991/gitsigns.nvim',
}

local gitsigns = require('gitsigns')

gitsigns.setup {
  signcolumn = true,
  current_line_blame = false,
}

vim.keymap.set('n', '<leader>gs', function()
  gitsigns.toggle_signs()
end, { desc = 'Toggle Git signs' })

vim.keymap.set('n', '<leader>gb', function()
  gitsigns.toggle_current_line_blame()
end, { desc = 'Toggle Git blame' })
