-- [[ Colorscheme ]]
local theme = vim.fn.expand('~/.local/state/theme/nvim.lua')
if vim.uv.fs_stat(theme) then
  dofile(theme)
else
  vim.pack.add({ 'https://github.com/folke/tokyonight.nvim' })
  vim.cmd.colorscheme('tokyonight-night')
end
