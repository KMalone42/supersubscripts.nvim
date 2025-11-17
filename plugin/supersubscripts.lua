-- ~/Development/macronize.nvim/plugin/macronize.lua
if vim.g.loaded_macronize then
  return
end
vim.g.loaded_macronize = true

-- default setup; user can override via require("macronize").setup(...)
require("macronize").setup()

