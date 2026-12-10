require("core.options")
require("core.autocmd")
require("core.lsp")
require("core.keymaps")
require("custom.notes")
require("custom.tabline")

for _, name in ipairs({
  "rosepine", "misc", "which-key", "fzf-lua", "gitsigns", "treesitter",
  "diffview", "conjure", "visual-multi", "copilotchat",
}) do
  require("plugins." .. name)
end
