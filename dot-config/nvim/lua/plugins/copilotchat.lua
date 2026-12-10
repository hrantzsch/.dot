vim.pack.add({
  -- default branch: tags stale (v0.1.4, 2023)
  "https://github.com/nvim-lua/plenary.nvim",
  -- default branch: tags stale (v4.7.4, 2025-10)
  "https://github.com/CopilotC-Nvim/CopilotChat.nvim",
})

require("CopilotChat").setup({ model = "gpt-5.6-terra" })

local map = vim.keymap.set
map("n", "<leader>ic", "<cmd>CopilotChatToggle<cr>",  { desc = "Toggle Chat" })
map("n", "<leader>ie", "<cmd>CopilotChatExplain<cr>", { desc = "Explain" })
map("n", "<leader>ir", "<cmd>CopilotChatReview<cr>",  { desc = "Review" })
map("v", "<leader>ic", ":'<,'>CopilotChat<cr>",       { desc = "Open Copilot Chat with selection" })
