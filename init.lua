-- init.lua

-- 加载核心设置
require("core.options")   -- 基础设置（行号、缩进等）
require("core.keymaps")   -- 快捷键

-- 加载所有插件配置（每个插件一个文件）
require("plugins.bufferline")
require("plugins.cmp")
require("plugins.lsp")
require("plugins.lualine")
require("plugins.nvim-tree")
require("plugins.nvim-treesitter")
require("plugins.telescope")
require("plugins.tokyonight")

