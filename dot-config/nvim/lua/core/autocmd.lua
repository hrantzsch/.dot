vim.api.nvim_create_autocmd("BufWritePre", {
  desc = "Strip trailing whitespace",
  pattern = "*",
  command = [[%s/\s\+$//e]],
})

vim.api.nvim_create_autocmd({ "TextYankPost", "TextPutPost" }, {
  desc = "Briefly highlight yanked/pasted text",
  callback = function() vim.hl.hl_op { timeout = 250 } end,
})

vim.api.nvim_create_autocmd({ "BufNewFile", "BufReadPre" }, {
  group = vim.api.nvim_create_augroup("UserPassSafety", { clear = true }),
  desc = "Disable swap/undo/backup/shada for pass(1) temp files",
  pattern = { "/dev/shm/pass.?*/?*.txt", "$TMPDIR/pass.?*/?*.txt", "/tmp/pass.?*/?*.txt" },
  callback = function()
    vim.opt_local.swapfile = false
    vim.opt_local.undofile = false
    vim.o.backup = false
    vim.o.writebackup = false
    vim.o.shada = ""
    vim.api.nvim_echo({ { "Editing password without leaky options", "None" } }, false, {})
  end,
})

local function highlight_cursor_word()
  if vim.w.cword_match then
    pcall(vim.fn.matchdelete, vim.w.cword_match)
    vim.w.cword_match = nil
  end
  if vim.fn.col("$") > 1000 then return end
  local word = vim.fn.expand("<cword>")
  if word:match("^[%w_]+$") then
    vim.w.cword_match = vim.fn.matchadd("CursorWordMatch", "\\V\\<" .. word .. "\\>", -1)
  end
end

vim.api.nvim_set_hl(0, "CursorWordMatch", { link = "LspReferenceText", default = true })
vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
  group = vim.api.nvim_create_augroup("UserCursorWord", { clear = true }),
  desc = "Highlight word under cursor",
  callback = highlight_cursor_word,
})
