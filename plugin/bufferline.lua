vim.opt.termguicolors = true

require("bufferline").setup {
    options = {
        -- 使用 nvim 内置lsp
        diagnostics = "nvim_lsp",
        -- 左侧让出 nvim-tree 的位置
        offsets = {{
            filetype = "NvimTree",
            text = "File Explorer",
            highlight = "Directory",
            text_align = "left"
        }}
    }
}

-- 优雅关闭当前 buffer 的函数
local function close_current_buffer()
  local current_buf = vim.api.nvim_get_current_buf()
  -- 获取除 NvimTree 等特殊的列之外的其他 buffer
  vim.cmd('bprevious')
  vim.cmd('bdelete ' .. current_buf)
end

-- 绑定键位，比如 <leader>c
vim.keymap.set('n', 'Q', close_current_buffer, { desc = 'Close Current Buffer' })
