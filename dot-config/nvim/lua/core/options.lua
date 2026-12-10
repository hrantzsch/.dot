vim.o.completeopt = "menu,menuone,popup,fuzzy"

vim.o.foldlevel = 99      -- start editing with all folds opened
vim.o.foldmethod = "expr" -- use tree-sitter for folding method
vim.o.foldexpr = "v:lua.vim.treesitter.foldexpr()"

vim.o.scrolloff = 3
vim.o.wrap = false
vim.o.linebreak = true      -- only wrap at chars in 'breakat'

vim.o.mouse = "a"

vim.o.winborder = [[single]]

vim.o.cursorline = true

vim.o.number = true         -- enable line number

vim.o.signcolumn = "yes"    -- always show sign column

vim.o.pumheight = 10        -- max height of completion menu

vim.o.list = true           -- use special characters to represent things like tabs or trailing spaces
vim.opt.listchars = {       -- show tabs and trailing spaces
    tab = "▏ ",
    trail = "·",
    extends = "»",
    precedes = "«",
}

vim.o.confirm = true     -- show dialog for unsaved file(s) before quit
vim.o.updatetime = 200   -- save swap file with 200ms debouncing

vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.smartindent = true
vim.o.shiftround = true
vim.o.shiftwidth = 0
vim.o.tabstop = 2
vim.o.expandtab = true

vim.o.undofile = true

vim.o.spelllang = "en_us,de"

vim.g.mapleader = vim.keycode("<space>")
vim.g.maplocalleader = vim.keycode(",")

vim.cmd.iabbrev("<expr> ddate strftime('%Y-%m-%d')")
-- a mapping rather than an abbreviation, so it expands without a trailing trigger character
vim.keymap.set("c", "%%", function()
    return vim.fn.getcmdtype() == ":" and vim.fn.expand("%:h") .. "/" or "%%"
end, { expr = true })

-- default statusline plus filetype and encoding before the ruler
vim.o.statusline = vim.o.statusline:gsub("%%{%% &ruler", "%%y %%{&fenc} %0", 1)
