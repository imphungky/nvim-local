-- Install the plugin's bundled preview server when the plugin is installed or updated.
vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(event)
    local data = event.data
    if data.spec.name == 'markdown-preview.nvim' and (data.kind == 'install' or data.kind == 'update') then
      vim.cmd.packadd('markdown-preview.nvim')
      vim.fn['mkdp#util#install']()
    end
  end,
})

vim.pack.add {
  'https://github.com/iamcco/markdown-preview.nvim',
}

vim.g.mkdp_filetypes = { 'markdown' }

vim.keymap.set('n', '<leader>m', '<cmd>MarkdownPreview<cr>', {
  desc = 'Open Markdown preview',
})
