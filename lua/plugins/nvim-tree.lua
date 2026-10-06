-- 默认不开启nvim-tree
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- require("nvim-tree").setup()

require("nvim-tree").setup({
  sort = {
    -- 传入一个自定义函数
    sorter = function(nodes)
      -- 先按文件类型（扩展名）分组，再按名称排序
      table.sort(nodes, function(a, b)
        -- 目录通常还是排在前面（可选，看你的偏好）
        if a.type == "directory" and b.type ~= "directory" then
          return true
        elseif a.type ~= "directory" and b.type == "directory" then
          return false
        end

        -- 提取扩展名，没有扩展名的当作空字符串处理
        local ext_a = a.extension or ""
        local ext_b = b.extension or ""

        -- 文件类型优先：按扩展名字母序排列
        if ext_a ~= ext_b then
          return ext_a < ext_b
        end

        -- 类型相同，再按文件名排序（忽略大小写）
        return a.name:lower() < b.name:lower()
      end)
      return nodes
    end,
  },
})
