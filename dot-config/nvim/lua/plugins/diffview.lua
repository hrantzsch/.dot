-- exact tag: tags are not semver (v0.39), so vim.version.range() rejects them; bump by hand
vim.pack.add({ { src = "https://github.com/dlyongemallo/diffview-plus.nvim", version = "v0.39" } })

require("diffview").setup({
  enhanced_diff_hl = true,     -- distinguish changed text from changed lines
  hide_merge_artifacts = true, -- keep *.orig / *.BACKUP.* out of the file panel
  clean_up_buffers = true,     -- don't leave diff buffers in the buffer list afterwards
  auto_close_on_empty = true,  -- staging the last file ends the review

  view = {
    default = {
      winbar_info = true, -- label which rev each window shows
      layout = "diff1_inline",
    },
    file_history = { layout = "diff1_inline" },
    merge_tool = { layout = "diff3_mixed" },
  },

  file_panel = {
    show_branch_name = true,
  },
})

local map = vim.keymap.set
map("n", "<leader>gv", "<cmd>DiffviewToggle<cr>",        { desc = "Diffview Toggle" })
map("n", "<leader>gg", "<cmd>DiffviewOpen HEAD^<cr>",    { desc = "Diff vs HEAD^" })
map("n", "<leader>gf", "<cmd>DiffviewFileHistory %<cr>", { desc = "File History" })
map("n", "<leader>gF", "<cmd>DiffviewFileHistory<cr>",   { desc = "Repo History" })
map("v", "<leader>gf", ":DiffviewFileHistory<cr>",       { desc = "History of Selection" })
