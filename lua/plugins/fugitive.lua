local gh = require('utils').gh
do
  vim.pack.add { gh 'tpope/vim-fugitive' }
end
vim.keymap.set('n', '<leader>G', '<Cmd>Git<CR>', { desc = 'Open git TUI' })
