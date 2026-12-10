return {
  {
    "CopilotC-Nvim/CopilotChat.nvim",
    branch = "main",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = { model = "gpt-5.6-terra" },
    keys = {
      { "<leader>ic", "<cmd>CopilotChatToggle<cr>",  desc = "Toggle Chat" },
      { "<leader>ie", "<cmd>CopilotChatExplain<cr>", desc = "Explain" },
      { "<leader>ir", "<cmd>CopilotChatReview<cr>",  desc = "Review" },
      { "<leader>ic", ":'<,'>CopilotChat<cr>", mode = "v", desc = "Open Copilot Chat with selection" },
    },
  },
}
