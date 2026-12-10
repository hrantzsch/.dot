-- default branch: tagging stopped (last tag 0.7, 2025-04)
vim.pack.add({ "https://github.com/ibhagwan/fzf-lua" })

require("fzf-lua").setup({
  defaults = { file_icons = "mini" },
  winopts = {
    height = 0.85,
    width = 0.80,
    preview = { layout = "flex" },
  },
  fzf_opts = { ["--layout"] = "reverse" },
})

local map = vim.keymap.set
map("n", "<c-p>",            "<cmd>FzfLua commands<cr>",     { desc = "Commands" })
map("n", "<leader><leader>", "<cmd>FzfLua resume<cr>",       { desc = "Resume picker" })
map("n", "<leader>B",        "<cmd>FzfLua buffers<cr>",      { desc = "Choose Buffer" })
map("n", "<leader>j",        "<cmd>FzfLua jumps<cr>",        { desc = "Jumplist" })
map("n", "<leader>o",        "<cmd>FzfLua files<cr>",        { desc = "Open File" })
map("n", "<leader>R",        "<cmd>FzfLua live_grep<cr>",    { desc = "Live Grep" })
map("n", "<leader>r",        "<cmd>FzfLua grep_cword<cr>",   { desc = "Grep Word" })
-- git
map("n", "<leader>go",       "<cmd>FzfLua git_status<cr>",   { desc = "Open Changed File" })
map("n", "<leader>gc",       "<cmd>FzfLua git_bcommits<cr>", { desc = "Browse File Commits" })
