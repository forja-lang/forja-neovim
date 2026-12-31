if vim.g.loaded_forja_neovim then
  return
end
vim.g.loaded_forja_neovim = 1
require("forja").setup()
