local opt = vim.opt

-- 行号
opt.relativenumber = true
opt.number = true

-- 缩进
opt.tabstop = 2 
opt.shiftwidth = 2 
opt.expandtab = true
opt.autoindent = true

-- 防止包裹
opt.wrap = false

-- 光标行
opt.cursorline = true

-- 启用鼠标
opt.mouse:append("a")

-- 系统剪贴板
opt.clipboard:append("unnamedplus")

-- 默认新窗口右和下
opt.splitright = true
opt.splitbelow = true

-- 搜索
opt.ignorecase = true
opt.smartcase = true

-- 外观
opt.termguicolors = true
opt.signcolumn = "yes"



-- git chackout and the file in buff will refresh
-- 设置一个 autocmd，在关键事件发生时检查文件是否被外部修改
vim.opt.autoread = true
vim.api.nvim_create_augroup("AutoReloadOnGitChange", { clear = true })
vim.api.nvim_create_autocmd(
  { "FocusGained", "TermLeave", "BufEnter", "WinEnter" },
  {
    pattern = "*",
    callback = function()
        -- 使用 pcall 避免因某些特殊 buffer 报错，比如无文件名的 buffer
        pcall(vim.cmd, "checktime")
    end,
    group = "AutoReloadOnGitChange",
    desc = "Check if any file was changed outside Neovim",
  }
)
