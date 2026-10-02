require("todo-comments").setup({
  signs = false, -- 关闭左侧 sign 栏的图标
  keywords = {
    FIX = { icon = "", color = "error", alt = { "FIXME", "BUG", "FIXIT", "ISSUE" } },
    TODO = { icon = "", color = "info" },
    HACK = { icon = "", color = "warning" },
    WARN = { icon = "", color = "warning", alt = { "WARNING", "XXX" } },
    PERF = { icon = "", alt = { "OPTIM", "PERFORMANCE", "OPTIMIZE" } },
    NOTE = { icon = "", color = "hint", alt = { "INFO" } },
    TEST = { icon = "", color = "test", alt = { "TESTING", "PASSED", "FAILED" } },
    -- 你可以按同样格式继续加
    REVIEW = { icon = "", color = "hint" },
  },
  highlight = {
    comments_only = true, -- 只在注释里高亮
  },
})

