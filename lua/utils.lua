local utils = {}
---Because most plugins are hosted on GitHub, you can use the helper
---function to have less repetition in the following sections.
---@param repo string
---@return string
function utils.gh(repo)
  return 'https://github.com/' .. repo
end
function utils.onPC()
  local device = os.getenv 'device'
  return device == 'pc'
end
return utils
