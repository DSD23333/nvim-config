require("nvim-autopairs").setup({
  check_ts = true,
})

-- 与 nvim-cmp 集成：
-- 确认函数、方法等补全项后，可以按补全内容自动处理括号。
local cmp = require("cmp")
local cmp_autopairs = require("nvim-autopairs.completion.cmp")

cmp.event:on(
  "confirm_done",
  cmp_autopairs.on_confirm_done()
)
