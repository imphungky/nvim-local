vim.pack.add {
  'https://github.com/ThePrimeagen/harpoon',
}

local harpoon = require('harpoon')

-- Required setup call
harpoon:setup()

-- Add current file to Harpoon list
vim.keymap.set('n', '<leader>a', function()
  harpoon:list():add()
end, { desc = 'Harpoon: Add file' })

-- Toggle the Harpoon quick menu
vim.keymap.set('n', '<leader>e', function()
  harpoon.ui:toggle_quick_menu(harpoon:list())
end, { desc = 'Harpoon: Toggle menu' })

