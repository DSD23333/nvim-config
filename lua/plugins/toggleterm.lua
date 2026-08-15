-- toggleterm.lua
local toggleterm = require("toggleterm")

toggleterm.setup({
    -- 快捷键
    open_mapping = [[<M-m>]],
    
    -- 打开后进入插入模式
    start_in_insert = true,
    
    -- 浮动模式
    direction = 'float',
    
    -- 浮动窗口详细配置
    float_opts = {
        -- 大小：宽 90%，高 85%
        --
        width = math.floor(vim.o.columns * 0.8),
        height = math.floor(vim.o.lines * 0.8),

        -- 边框样式：single, double, rounded, solid, shadow, curved
        border = 'curved',
        
        -- 透明度：0 不透明，100 完全透明
        winblend = 0,
        
        -- 标题（可选）
        title = ' Terminal ',
        title_pos = 'center',  -- 'left', 'center', 'right'
    },
    
    -- 其他配置
    close_on_exit = true,
    hide_numbers = true,
    shade_terminals = false,
    shading_factor = 2,
    persist_size = true,
})
