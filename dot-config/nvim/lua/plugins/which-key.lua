---@format disable-next
local groups = {
  { "<leader>c", group = "Config" },
  { "<leader>g", group = "Git" },
  { "<leader>i", group = "Copilot" },
  { "<leader>l", group = "LSP" },
  { "<leader>v", group = "Visual Multi" },
  { "<leader>v", desc = "Visual Multi", mode = "v" },
}

return {
  "folke/which-key.nvim",
  version = "*",
  dependencies = { 'nvim-mini/mini.icons' },
  lazy = false,
  opts = {},
  config = function(_, opts)
    vim.o.timeoutlen = 300

    require("which-key").setup(opts)
    require("which-key").add(groups)
  end,
}
