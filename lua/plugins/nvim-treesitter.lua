-- README 使用 nvim-treesitter 的 master 分支（兼容 Neovim 0.11 的维护接口）。
-- 默认 main 分支已经改写，不能直接套用这套配置。
require("nvim-treesitter.configs").setup({
  ensure_installed = {
    "c",
    "cpp",
    "verilog",
    "html",
    "css",
    "lua",
    "vim",
    "vimdoc",
    "bash",
    "json",
    "markdown",
    "markdown_inline",
  },
  sync_install = false,
  auto_install = false,

  highlight = {
    enable = true,
  },
  indent = {
    enable = true,
  },
})
