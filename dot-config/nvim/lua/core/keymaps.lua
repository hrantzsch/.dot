local function toggle_wrap()
  vim.o.wrap = not vim.o.wrap
end

local function toggle_prose_mode()
  if vim.o.wrap or vim.o.spell then
    vim.o.wrap = false
    vim.o.spell = false
    print('Prose mode off')
  else
    vim.o.wrap = true
    vim.o.spell = true
    print('Prose mode on')
  end
end

local function word_under_cursor()
  if vim.bo.buftype ~= "" then
    vim.cmd("normal! \r")
    return
  end
  vim.fn.setreg('/', '\\<' .. vim.fn.expand('<cword>') .. '\\>')
  vim.cmd('set hlsearch') -- force highlight update
end

local map = vim.keymap.set
local tabline = require("custom.tabline")

map("n", "<c-c>",      '"+yy',                                     { desc = "Copy to system clipboard" })
map("v", "<c-c>",      '"+y',                                      { desc = "Copy to system clipboard" })
map("n", "<cr>",       word_under_cursor,                          { desc = "Search word under cursor" })

map("n", "<leader>d",  "<cmd>bp|bd #<cr>",                         { desc = "Close Buffer" })
map("n", "<leader>q",  "<cmd>cclose<cr>",                          { desc = "Close Quickfix" })

map("n", "<f12>",      "<cmd>10split | terminal f12 %<cr>",        { desc = "f12" })

map("n", "<leader>b",  tabline.pick,                               { desc = "Pick Buffer" })

map("n", "<leader>cc", "<cmd>packupdate ++offline ++lockfile<cr>", { desc = "Plugin overview" })
map("n", "<leader>ce", "<cmd>edit $MYVIMRC<cr>",                   { desc = "Open Config" })
map("n", "<leader>cu", "<cmd>packupdate<cr>",                      { desc = "Update plugins" })

map("n", "<leader>n",  "<cmd>Note<cr>",                            { desc = "Notes" })

map("n", "<leader>p",  toggle_prose_mode,                          { desc = "Toggle Prose Mode" })

map("n", "<leader>w",  toggle_wrap,                                { desc = "Toggle Wrap" })
map("n", "<leader>y",  ':let @+=expand("%:p")<cr>',                { desc = "Yank file name" })
