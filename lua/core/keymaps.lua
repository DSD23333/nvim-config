vim.g.mapleader = " "
local keymap = vim.keymap


-- ---------- 插入模式 ---------- ---
keymap.set("i", "jk", "<ESC>")
keymap.set("i", "jj", "<ESC>")
keymap.set("i", "kk", "<ESC>")

-- ---------- 视觉模式 ---------- ---
-- 单行或多行移动
keymap.set("v", "J", "10j")
keymap.set("v", "K", "10k")

-- ---------- 正常模式 ---------- ---
-- 窗口
keymap.set("n", "<leader>sv", "<C-w>v") -- 水平新增窗口 
keymap.set("n", "<leader>sh", "<C-w>s") -- 垂直新增窗口

-- quit write
keymap.set("n", "W", ":w<CR>")

-- 取消高亮
keymap.set("n", "<leader>nh", ":nohl<CR>")

-- 切换buffer
keymap.set("n", "L", ":bnext<CR>")
keymap.set("n", "H", ":bprevious<CR>")

-- switch pane
keymap.set("n", "<leader>h", "<C-w>h")
keymap.set("n", "<leader>j", "<C-w>j")
keymap.set("n", "<leader>k", "<C-w>k")
keymap.set("n", "<leader>l", "<C-w>l")

-- 多行移动
keymap.set("n","J","10j")
keymap.set("n","K","10k")

-- 禁用 宏录制 转为前向搜索
keymap.set("n","q","F")

-- nvim-tree open
keymap.set("n", "<leader>w", ":NvimTreeToggle<CR>")

-- 显示文件的绝对路径
vim.api.nvim_set_keymap('n', '<leader>fp',
    ':echo "📁 " . expand("%:p")<CR>', { noremap = true, silent = true })

-- o: 使用 o/O 时自动插入注释符号
vim.opt.formatoptions = vim.opt.formatoptions - {"o"}

vim.keymap.set("n", "<leader>rs", ":source ~/.config/nvim/init.lua<CR>")

