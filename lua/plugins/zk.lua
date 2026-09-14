local gh = require('utils').gh
local pc = require('utils').onPC()
do
  vim.pack.add { gh 'zk-org/zk-nvim' }
end
require('zk').setup {
  picker_option = {
    telescope = require('telescope.themes').get_ivy(),
  },
}
---@param desc string
local function opts(desc)
  return { noremap = true, silent = false, desc = desc }
end

-- Create a new note after asking for its title.
vim.api.nvim_set_keymap('n', '<leader>zn', "<Cmd>ZkNew { title = vim.fn.input('Title: ') }<CR>", opts("Create new note from title"))
-- Open notes.
vim.api.nvim_set_keymap('n', '<leader>zo', "<Cmd>ZkNotes { sort = { 'modified' } }<CR>", opts("Open all notes"))
-- Open notes associated with the selected tags.
vim.api.nvim_set_keymap('n', '<leader>zt', '<Cmd>ZkTags<CR>', opts("Open notes from tags"))

-- Search for the notes matching a given query.
vim.api.nvim_set_keymap('n', '<leader>zf', "<Cmd>ZkNotes { sort = { 'modified' }, match = { vim.fn.input('Search: ') } }<CR>", opts("fopen notes from query"))
vim.keymap.set('n', '<leader>zl', function()
  vim.cmd "$put=''"
  vim.cmd 'ZkInsertLink'
end)
-- Search for the notes matching the current visual selection.
vim.api.nvim_set_keymap('v', '<leader>zf', ":'<,'>ZkMatch<CR>", opts("Open notes from visual selection"))
-- Add the key mappings only for Markdown files in a zk notebook.
if require('zk.util').notebook_root(vim.fn.expand '%:p') ~= nil then
  local function map(...)
    vim.api.nvim_buf_set_keymap(0, ...)
  end

  -- Open the link under the caret.
  map('n', '<CR>', '<Cmd>lua vim.lsp.buf.definition()<CR>', opts("Open link"))

  -- Create a new note after asking for its title.
  -- This overrides the global `<leader>zn` mapping to create the note in the same directory as the current buffer.
  map('n', '<leader>zn', "<Cmd>ZkNew { dir = vim.fn.expand('%:p:h'), title = vim.fn.input('Title: ') }<CR>", "Create new note in current BUFFER dir")
  -- Create a new note in the same directory as the current buffer, using the current selection for title.
  map('v', '<leader>znt', ":'<,'>ZkNewFromTitleSelection { dir = vim.fn.expand('%:p:h') }<CR>", opts"Create new note in current BUFFER with visual selection AS TITLE")
  -- Create a new note in the same directory as the current buffer, using the current selection for note content and asking for its title.
  map('v', '<leader>znc', ":'<,'>ZkNewFromContentSelection { dir = vim.fn.expand('%:p:h'), title = vim.fn.input('Title: ') }<CR>", opts"Create new note in current BUFFER with visual selecton AS CONTENT and input title")

  -- Open notes linking to the current buffer.
  map('n', '<leader>zb', '<Cmd>ZkBacklinks<CR>', opts("Open notes that link to current buffer"))
  -- Alternative for backlinks using pure LSP and showing the source context.
  --map('n', '<leader>zb', '<Cmd>lua vim.lsp.buf.references()<CR>', opts)
  -- Open notes linked by the current buffer.
  map('n', '<leader>zl', '<Cmd>ZkLinks<CR>', opts("Open notes that current buffers links to"))

  -- Preview a linked note.
  map('n', 'K', '<Cmd>lua vim.lsp.buf.hover()<CR>', opts("Preview linked note"))
  -- Open the code actions for a visual selection.
  map('v', '<leader>za', ":'<,'>lua vim.lsp.buf.range_code_action()<CR>", opts("Open actions on visual selection"))
end
