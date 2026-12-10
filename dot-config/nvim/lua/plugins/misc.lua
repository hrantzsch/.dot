vim.pack.add({
  -- release tags (semver)
  { src = "https://github.com/nvim-mini/mini.icons",            version = vim.version.range("*") },
  -- release tags (semver)
  { src = "https://github.com/HiPhish/rainbow-delimiters.nvim", version = vim.version.range("*") },
  -- default branch: no tags
  "https://github.com/brenoprata10/nvim-highlight-colors",
  -- pinned commit: dormant upstream (last commit 2024-07), last tag 2018
  { src = "https://github.com/tpope/vim-repeat",   version = "65846025c15494983dafe5e3b46c8f88ab2e9635" },
  -- pinned commit: dormant upstream (last commit 2022-10), last tag 2021
  { src = "https://github.com/tpope/vim-surround", version = "3d188ed2113431cf8dac77be61b842acb64433d9" },
})

require("mini.icons").setup()
require("nvim-highlight-colors").setup({ enable_named_colors = false })
