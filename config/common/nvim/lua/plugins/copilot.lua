-- [[ Copilot ]]
vim.pack.add({
  "https://github.com/zbirenbaum/copilot.lua",
  "https://github.com/fang2hou/blink-copilot",
  'https://github.com/nvim-lua/plenary.nvim',
})

require("copilot").setup({
  suggestion = { enabled = false },
  panel = { enabled = false },
})

