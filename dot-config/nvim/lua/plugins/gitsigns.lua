-- release tags (semver)
vim.pack.add({ { src = "https://github.com/lewis6991/gitsigns.nvim", version = vim.version.range("*") } })

local gs = require("gitsigns")
gs.setup({ current_line_blame_opts = { delay = 50 } })

-- in diff mode (Diffview, :Gitsigns diffthis) fall back to the built-in hunk motions
local function nav_hunk(dir, key)
  return function()
    if vim.wo.diff then
      vim.cmd.normal({ vim.v.count1 .. key, bang = true })
    else
      gs.nav_hunk(dir)
    end
  end
end

local map = vim.keymap.set
map("n", "<leader>gb", "<cmd>Gitsigns blame<cr>",                     { desc = "Blame" })
map("n", "<leader>gd", "<cmd>Gitsigns diffthis<cr>",                  { desc = "Show Diff" })
map("n", "<leader>gh", "<cmd>Gitsigns toggle_linehl<cr>",             { desc = "Toggle line highlighting" })
map("n", "<leader>gl", "<cmd>Gitsigns blame_line<cr>",                { desc = "Blame" })
map("n", "<leader>gL", function() gs.blame_line({ full = true }) end, { desc = "Full Blame" })
map("n", "<leader>gp", "<cmd>Gitsigns preview_hunk<cr>",              { desc = "Preview Hunk" })
map("n", "<leader>gq", "<cmd>Gitsigns setqflist<cr>",                 { desc = "Fill Quickfix" })
map("n", "<leader>gR", "<cmd>Gitsigns reset_buffer<cr>",              { desc = "Reset Buffer" })
map("n", "<leader>gr", "<cmd>Gitsigns reset_hunk<cr>",                { desc = "Reset Hunk" })
map("n", "<leader>gS", "<cmd>Gitsigns stage_buffer<cr>",              { desc = "Stage Buffer" })
map("n", "<leader>gs", "<cmd>Gitsigns stage_hunk<cr>",                { desc = "Stage Hunk" })
map("n", "[c",         nav_hunk("prev", "[c"),                        { desc = "Prev Hunk" })
map("n", "]c",         nav_hunk("next", "]c"),                        { desc = "Next Hunk" })
