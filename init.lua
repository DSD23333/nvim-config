-- 当前 nvim-lspconfig 要求 Neovim 0.11.3 或更新版本。
if vim.fn.has("nvim-0.11.3") == 0 then
  vim.notify(
    "此配置需要 Neovim 0.11.3+；请先升级 Neovim，再加载本配置。",
    vim.log.levels.ERROR
  )
  return
end

-- 必须在加载插件前设置 Leader。
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- 禁用文件类型推荐缩进风格(scala)
vim.g.filetype_recommended_style = 0

-- 使用 nvim-tree 替代 netrw。
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- 提前加载 ~/.local/share/nvim/site/pack/*/start/ 中的原生插件。
-- 这样下面的 require() 就能找到手动 clone 的插件，无需插件管理器。
vim.cmd("packloadall")

-- 核心配置
require("core.options")
require("core.keymaps")

-- 主题
require("plugins.tokyonight")

-- 界面与通用功能
require("plugins.bufferline")
require("plugins.gitsigns")
require("plugins.nvim-tree")
require("plugins.nvim-treesitter")
require("plugins.telescope")
require("plugins.toggleterm")
require("plugins.ibl")
require("plugins.todo-comments")

-- 补全必须先于 LSP 加载，LSP 才能取得 cmp_nvim_lsp 的扩展能力。
require("plugins.cmp")
require("plugins.autopairs")
require("plugins.lsp")
require("plugins.metals")

vim.lsp.log.set_level(vim.log.levels.WARN)
