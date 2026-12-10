-- update parsers whenever nvim-treesitter itself is installed or updated
vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    if ev.data.spec.name == "nvim-treesitter" and (ev.data.kind == "install" or ev.data.kind == "update") then
      if not ev.data.active then vim.cmd.packadd("nvim-treesitter") end
      vim.cmd("TSUpdate")
    end
  end,
})

vim.pack.add({
  -- default branch (main): tags belong to the old master branch
  "https://github.com/nvim-treesitter/nvim-treesitter",
  -- default branch (main): no tags, must match nvim-treesitter main
  "https://github.com/nvim-treesitter/nvim-treesitter-textobjects",
  -- default branch (master): tags stale, must match nvim-treesitter main
  "https://github.com/nvim-treesitter/nvim-treesitter-context",
})

require("treesitter-context").setup({ max_lines = 4, mode = "topline" })

local map = vim.keymap.set
local ts_move = require("custom.ts-move")
local context = require("treesitter-context")
local move = require("nvim-treesitter-textobjects.move")
local swap = require("nvim-treesitter-textobjects.swap")
local nxo = { "n", "x", "o" }

local function jump(fn, query)
  return function() move[fn](query, "textobjects") end
end

local function swap_param(fn)
  return function() swap[fn]("@parameter.inner") end
end

map("n", "]n",        ts_move.next,                                    { desc = "TS next sibling node" })
map("n", "[n",        ts_move.prev,                                    { desc = "TS prev sibling node" })
map("n", "<c-h>",     context.go_to_context,                           { desc = "Go to context" })

map(nxo, "[f",        jump("goto_previous_start", "@function.outer"),  { desc = "Prev function start" })
map(nxo, "]f",        jump("goto_next_start", "@function.outer"),      { desc = "Next function start" })
map(nxo, "[F",        jump("goto_previous_end", "@function.outer"),    { desc = "Prev function end" })
map(nxo, "]F",        jump("goto_next_end", "@function.outer"),        { desc = "Next function end" })
map(nxo, "[a",        jump("goto_previous_start", "@parameter.inner"), { desc = "Prev parameter" })
map(nxo, "]a",        jump("goto_next_start", "@parameter.inner"),     { desc = "Next parameter" })
map("n", "<leader>a", swap_param("swap_next"),                         { desc = "Swap next parameter" })
map("n", "<leader>A", swap_param("swap_previous"),                     { desc = "Swap previous parameter" })
