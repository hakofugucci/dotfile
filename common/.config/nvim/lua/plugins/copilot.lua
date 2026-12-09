-- [[ Copilot ]]
vim.pack.add({
  "https://github.com/zbirenbaum/copilot.lua",
  "https://github.com/fang2hou/blink-copilot",
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/copilotC-Nvim/CopilotChat.nvim',
})

require("copilot").setup({
  suggestion = { enabled = false },
  panel = { enabled = false },
})

require("CopilotChat").setup({
  model = "auto",
  auto_insert_mode = true,
})

vim.keymap.set({ "n", "v" }, "<leader>cc", "<cmd>CopilotChatToggle<cr>", { desc = "Copilot Chat" })
vim.keymap.set("v", "<leader>ce", "<cmd>CopilotChatExplain<cr>", { desc = "explain code" })
vim.keymap.set("v", "<leader>cf", "<cmd>CopilotChatFix<cr>", { desc = 'fix code' })
