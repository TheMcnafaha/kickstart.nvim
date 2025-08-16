-- File: lua/custom/plugins/autopairs.lua
--require('lazy').setup {

return {
  'ngtuonghy/live-server-nvim',
  event = 'VeryLazy',
  build = ':LiveServerInstall',
  config = function()
    require('live-server-nvim').setup {}
  end,
}
