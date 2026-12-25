
-- Metals: Scala Language Server

local metals = require("metals")

-- 使用 Metals 官方提供的基础配置。
local metals_config = metals.bare_config()

-- 复用 nvim-cmp 的补全能力。
-- 不依赖 vim.lsp.config("*")，显式传给 Metals。
metals_config.capabilities =
    require("cmp_nvim_lsp").default_capabilities()

-- Metals 的消息提示需要显示。
vim.opt_global.shortmess:remove("F")

-- 自动启动 / 连接 Metals。
local group = vim.api.nvim_create_augroup("nvim-metals", {
    clear = true,
})

vim.api.nvim_create_autocmd("FileType", {
    group = group,
    pattern = { "scala", "sbt", "java" },
    callback = function()
        metals.initialize_or_attach(metals_config)
    end,
})

