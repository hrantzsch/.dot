vim.diagnostic.config({
  virtual_text = false,
  virtual_lines = false,
  severity_sort = true,
  jump = {
    on_jump = function() vim.diagnostic.open_float({ focus = false }) end,
    severity = vim.diagnostic.severity.ERROR,
  },
  float = { source = true },
})

-- enable lsp completion
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspAttach", { clear = true }),
  desc = "Enable built-in LSP completion",
  callback = function(ev)
    vim.lsp.completion.enable(true, ev.data.client_id, ev.buf)
  end,
})

vim.lsp.enable({ 'lua_ls', 'pylsp', 'clojure_lsp', 'markdown_oxide', 'copilot' })
vim.lsp.inline_completion.enable()

local function toggle_virtual_text()
  local vt = vim.diagnostic.config().virtual_text
  vim.diagnostic.config({ virtual_text = not vt })
end

local map = vim.keymap.set

map("n", "<leader>f",  vim.lsp.buf.format,                      { desc = "Format" })
map("n", "<leader>lS", "<cmd>FzfLua lsp_workspace_symbols<cr>", { desc = "Workspace Symbols" })
map("n", "<leader>ld", "<cmd>FzfLua diagnostics_workspace<cr>", { desc = "Diagnostics" })
map("n", "<leader>lq", "<cmd>FzfLua quickfix<cr>",              { desc = "Quickfix" })
map("n", "<leader>lt", toggle_virtual_text,                     { desc = "Toggle Virtual Text" })
map("n", "<leader>lu", "<cmd>FzfLua lsp_references<cr>",        { desc = "References" })

map("i", "<tab>", function()
  if not vim.lsp.inline_completion.get() then return "<tab>" end
end, { expr = true, desc = "Accept Copilot suggestion" })
map("i", "<c-.>", function() vim.lsp.inline_completion.select({ count = 1 }) end,  { desc = "Next Copilot suggestion" })
map("i", "<c-,>", function() vim.lsp.inline_completion.select({ count = -1 }) end, { desc = "Prev Copilot suggestion" })
