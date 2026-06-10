local gh = require('utils').gh
-- ============================================================
-- SECTION 6: FORMATTING
-- conform.nvim setup and keymap
-- ============================================================
do
  -- [[ Formatting ]]
  vim.pack.add { gh 'stevearc/oil.nvim' }
  require('oil').setup {
    default_file_explorer = true,
    use_default_keymaps = true,
    view_options = {
      show_hidden = true,
    },
  }

  vim.keymap.set({ 'n', 'v' }, '<leader>f', function()
    require('conform').format { async = true }
  end, { desc = '[F]ormat buffer' })
end
vim.keymap.set('n', '<leader>o', '<Cmd>Oil<CR>', { desc = 'Open dir TUI' })
