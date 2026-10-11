local actions = require("diffview.actions")

require("diffview").setup({
  diff_binaries = false,
  enhanced_diff_hl = true, -- 增强 diff 高亮
  use_icons = true,        -- 需要 nvim-web-devicons
  watch_index = true,      -- 自动刷新 index 变化
  view = {
    default = {
      layout = "diff2_horizontal", -- 左右分屏
      disable_diagnostics = true,  -- 保持视图干净
    },
  },
  file_panel = {
    listing_style = "tree",      -- 树状显示文件
    tree_options = { flatten_dirs = true },
    win_config = { position = "left", width = 40 },
  },
  keymaps = {
    view = {
      { "n", "q", "<Cmd>DiffviewClose<CR>", { desc = "关闭 Diffview" } },
      { "n", "<leader>b", actions.toggle_files, { desc = "切换文件面板" } },
      { "n", "]c", actions.select_next_entry, { desc = "下一个变更文件" } },
      { "n", "[c", actions.select_prev_entry, { desc = "上一个变更文件" } },
    },
  },
})
