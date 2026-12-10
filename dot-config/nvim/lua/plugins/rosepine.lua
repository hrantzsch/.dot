-- release tags (semver)
vim.pack.add({ { src = "https://github.com/rose-pine/neovim", name = "rose-pine", version = vim.version.range("*") } })

require("rose-pine").setup({
  variant = "auto",
  disable_background = true,
  dim_nc_background = true,
  -- rose (default) is too close to love, making changes look like deletions
  groups = {
    git_change = "iris",
    git_text = "gold",
  },
})
vim.cmd.colorscheme("rose-pine")
