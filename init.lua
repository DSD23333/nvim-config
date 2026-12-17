-- core
require("core.options")
require("core.keymaps")

-- plugins
require("plugins.bufferline")
require("plugins.lualine")
require("plugins.gitsigns")

require("plugins.nvim-tree")

require("plugins.nvim-treesitter")
require("plugins.cmp")
require("plugins.lsp")

require("plugins.telescope")
require("plugins.toggleterm")
require("plugins.ibl")

require("plugins.todo-comments")

vim.lsp.set_log_level("WARN")
