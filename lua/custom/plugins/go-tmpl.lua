-- lazy.nvim --
vim.filetype.add {
  extension = {
    gotmpl = 'gotmpl',
    gohtml = 'gotmpl',
    gohtmltmpl = 'gotmpl',
    gohtxttmpl = 'gotmpl',
    gohtexttmpl = 'gotmpl',
  },
}
--fix terraform and hcl comment string
vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('FixTerraformCommentString', { clear = true }),
  callback = function(ev)
    vim.bo[ev.buf].commentstring = '{{/*%s*/}}'
  end,
  pattern = { 'gotmpl', 'hcl' },
})
return {}
