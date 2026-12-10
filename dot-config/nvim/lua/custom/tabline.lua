-- Minimal buffer line: lists buffers in the tabline, pick one with a letter.
local M = {}

local labels = "asdfjklghqweruiopzxcvbnmty"
local picking = false

local function listed()
  return vim.tbl_filter(function(b) return vim.bo[b].buflisted end, vim.api.nvim_list_bufs())
end

function M.render()
  local cur = vim.api.nvim_get_current_buf()
  local s = ""
  for i, b in ipairs(listed()) do
    local name = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(b), ":t")
    if name == "" then name = "[No Name]" end
    local label = picking and ("%#TabLineSel#" .. labels:sub(i, i) .. " ") or ""
    s = s .. "%" .. b .. "@v:lua.require'custom.tabline'.click@"
        .. (b == cur and "%#TabLineSel#" or "%#TabLine#") .. " " .. label
        .. (b == cur and "%#TabLineSel#" or "%#TabLine#")
        .. name:gsub("%%", "%%%%") .. (vim.bo[b].modified and " +" or "") .. " %T"
  end
  s = s .. "%#TabLineFill#%="
  local ntabs = vim.fn.tabpagenr("$")
  if ntabs > 1 then
    local curtab = vim.fn.tabpagenr()
    for t = 1, ntabs do
      s = s .. (t == curtab and "%#TabLineSel#" or "%#TabLine#") .. "%" .. t .. "T " .. t .. " %T"
    end
  end
  return s
end

function M.click(buf) vim.api.nvim_set_current_buf(buf) end

function M.pick()
  picking = true
  vim.cmd.redrawtabline()
  local ok, char = pcall(vim.fn.getcharstr)
  picking = false
  vim.cmd.redrawtabline()
  local i = ok and labels:find(char, 1, true)
  local buf = i and listed()[i]
  if buf then vim.api.nvim_set_current_buf(buf) end
end

vim.o.showtabline = 2
vim.o.tabline = "%!v:lua.require'custom.tabline'.render()"

return M
