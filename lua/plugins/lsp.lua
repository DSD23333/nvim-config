-- 诊断显示
vim.diagnostic.config({
  virtual_text = {
    source = true,
    prefix = "●",
  },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "✘",
      [vim.diagnostic.severity.WARN] = "▲",
      [vim.diagnostic.severity.INFO] = "●",
      [vim.diagnostic.severity.HINT] = "◆",
    },
  },
  float = {
    source = true,
    border = "rounded",
  },
  update_in_insert = false,
  severity_sort = true,
})
vim.opt.signcolumn = "yes"

-- 所有语言服务器共享 nvim-cmp 的补全能力。
-- nvim-lspconfig 提供各服务器的 cmd、filetypes、root_markers 等默认配置。
local capabilities = require("cmp_nvim_lsp").default_capabilities()
capabilities.textDocument.completion.completionItem.snippetSupport = true

vim.lsp.config("*", {
  capabilities = capabilities,
})

-- C / C++
vim.lsp.config("clangd", {
  cmd = {
    "clangd",
    "--background-index",
    "--clang-tidy",
    "--completion-style=detailed",
    "--function-arg-placeholders",
    "--fallback-style=llvm",
    "--header-insertion=never",
    "-j=8",
    "--pch-storage=memory",
  },
  init_options = {
    usePlaceholders = true,
    completeUnimported = true,
  },
})

-- SystemVerilog
-- 优先使用 PATH 中的 slang-server；未放入 PATH 时，尝试下面的本地路径。
local slang_server_cmd = "slang-server"
if vim.fn.executable(slang_server_cmd) == 0 then
  local local_server = vim.fn.expand("~/software/slang-server/slang-server")
  if vim.fn.executable(local_server) == 1 then
    slang_server_cmd = local_server
  end
end

vim.lsp.config("slang_server", {
  cmd = { slang_server_cmd },
})

-- HTML 和 CSS 使用 nvim-lspconfig 的默认配置，无需重复设置 cmd。

vim.lsp.enable({
  "clangd",
  "slang_server",
  "html",
  "cssls",
})

-- LSP 快捷键只在对应 buffer attach 后生效。
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspConfig", {}),
  callback = function(ev)
    local function map(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = ev.buf, desc = desc })
    end

    map("n", "gD", vim.lsp.buf.declaration, "跳转到声明")
    map("n", "gd", vim.lsp.buf.definition, "跳转到定义")
    map("n", "gw", vim.lsp.buf.hover, "显示悬浮文档")
    map("n", "gi", vim.lsp.buf.implementation, "跳转到实现")
    map("n", "gr", vim.lsp.buf.references, "查找引用")
    map("n", "<leader>rn", vim.lsp.buf.rename, "重命名符号")
    map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "代码操作")

    map("n", "[d", function()
      vim.diagnostic.jump({ count = -1, float = true })
    end, "上一个诊断")
    map("n", "]d", function()
      vim.diagnostic.jump({ count = 1, float = true })
    end, "下一个诊断")
    map("n", "<leader>e", vim.diagnostic.open_float, "显示当前行诊断")
  end,
})
