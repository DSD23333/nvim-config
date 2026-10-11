-- 配置错误/警告的显示方式
vim.diagnostic.config({
  -- 当前行显示虚拟文本（代码行尾显示错误信息）
  virtual_text = {
    source = true,           -- 显示错误来源（如 clangd）
    prefix = "●",            -- 前缀符号
  },
  -- 侧边栏显示错误符号
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "✘",
      [vim.diagnostic.severity.WARN] = "▲",
      [vim.diagnostic.severity.INFO] = "●",
      [vim.diagnostic.severity.HINT] = "◆",
    },
  },
  -- 浮窗显示（光标悬停或执行命令时显示详细信息）
  float = {
    source = true,
    border = "rounded",      -- 圆角边框
  },
  -- 插入模式不更新诊断（省资源）
  update_in_insert = false,
  -- 按严重程度排序
  severity_sort = true,
})

-- 确保侧边栏显示诊断图标
vim.opt.signcolumn = "yes"

-- ========== 2. 获取 cmp 补全能力 ==========
local capabilities = vim.lsp.protocol.make_client_capabilities()
local ok, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
if ok then
  capabilities = cmp_nvim_lsp.default_capabilities()
end








-- ========== 3. 配置 clangd ==========
vim.lsp.config("clangd", {
  cmd = {
    "clangd",
    "--background-index",
    "--clang-tidy",
    "--header-insertion=iwyu",
    "--completion-style=detailed",
    "--function-arg-placeholders",
    "--fallback-style=llvm",
    "--header-insertion=never",
    "-j=8",                       -- 限制索引线程数（根据你的 CPU 核心数调整，避免卡死）
    "--pch-storage=memory",       -- 预编译头文件存在内存中，提升响应速度
  },
  capabilities = capabilities,
  init_options = {
    usePlaceholders = true,
    completeUnimported = true,
  },
})

vim.lsp.enable("clangd")







-- ========== 配置 slang-server ==========
vim.lsp.config("slang_server", {
    cmd = {
        "/home/dsd/software/slang-server/slang-server",
    },

    capabilities = capabilities,
})

vim.lsp.enable("slang_server")








-- HTML / CSS / Emmet

local capabilities = vim.lsp.protocol.make_client_capabilities()

-- 让 LSP 支持 LuaSnip 等提供的 snippet 补全
capabilities.textDocument.completion.completionItem.snippetSupport = true

-- HTML
vim.lsp.config("html", {
    capabilities = capabilities,
})

-- CSS
vim.lsp.config("cssls", {
    capabilities = capabilities,
})

-- Emmet
vim.lsp.config("emmet_language_server", {
    capabilities = capabilities,
})

-- 只启用 HTML、CSS 相关服务
vim.lsp.enable({
    "html",
    "cssls",
    "emmet_language_server",
})




-- Rust LSP
vim.lsp.config('rust_analyzer', {
    settings = {
        ['rust-analyzer'] = {
            check = {
                command = 'clippy',
            },
            cargo = {
                allFeatures = true,
            },
            procMacro = {
                enable = true,
            },
        },
    },
})

vim.lsp.enable('rust_analyzer')




-- ========== 5. LSP 按键绑定 ==========
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspConfig", {}),
  callback = function(ev)
    local opts = { buffer = ev.buf }
    
    -- LSP 跳转相关
    vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
    vim.keymap.set("n", "<space>k", vim.lsp.buf.hover, opts)
    vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
    vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
    vim.keymap.set("n", "<space>rn", vim.lsp.buf.rename, opts)
    vim.keymap.set({ "n", "v" }, "<space>ca", vim.lsp.buf.code_action, opts)
    
    -- ========== 诊断导航快捷键（新增） ==========
    -- 跳到上一个/下一个错误/警告
    vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)
    vim.keymap.set("n", "]d", vim.diagnostic.goto_next, opts)
    
    -- 显示当前行的诊断信息（浮窗）
    vim.keymap.set("n", "<space>e", vim.diagnostic.open_float, opts)
  end,
})
