-- [[ Basic Autocommands ]]
--  See `:help lua-guide-autocommands`

-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.highlight.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function()
    vim.highlight.on_yank()
  end,
})

vim.keymap.set('n', '<leader>tp', function()
  -- Get the current file's directory path
  local starter_dir = string.format('cd %s', vim.fn.getcwd())
  local current_file_dir = string.format('cd %s', vim.fn.expand '%:p:h')
  print('current dir', current_file_dir, starter_dir)
  -- Change Neovim's working directory to the current file's directory
  vim.cmd(current_file_dir)

  -- Open a terminal in a new vertical split, which will inherit the new cwd
  vim.cmd 'vsplit'
  vim.cmd 'terminal'

  -- Optional: automatically enter insert mode in the terminal
  vim.cmd 'startinsert'

  -- Change Neovim's working directory to the current file's directory
  vim.cmd(starter_dir)
end, { desc = 'Open terminal in parent directory of current buffer' })
