-- release tags (semver)
vim.pack.add({ { src = "https://github.com/folke/which-key.nvim", version = vim.version.range("*") } })

vim.o.timeoutlen = 300

local wk = require("which-key")
wk.setup()
wk.add({
  { "<leader>c", group = "Config" },
  { "<leader>g", group = "Git" },
  { "<leader>i", group = "Copilot" },
  { "<leader>l", group = "LSP" },
  { "<leader>v", group = "Visual Multi" },
  { "<leader>v", desc = "Visual Multi", mode = "v" },
})
