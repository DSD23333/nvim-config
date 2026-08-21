local dap = require("dap")
local dapui = require("dapui")
local dap_virtual_text = require("nvim-dap-virtual-text")

-- dap-ui
dapui.setup({
  icons = { expanded = "▾", collapsed = "▸" },
  mappings = {
    expand = "<CR>",
    open = "o",
    remove = "d",
    edit = "e",
    repl = "r",
    toggle = "t",
  },
  layouts = {
    {
      elements = {
        { id = "scopes", size = 0.25 },
        { id = "breakpoints", size = 0.25 },
        { id = "stacks", size = 0.25 },
        { id = "watches", size = 0.25 },
      },
      size = 40,
      position = "left",
    },
    {
      elements = {
        { id = "repl", size = 0.5 },
        { id = "console", size = 0.5 },
      },
      size = 10,
      position = "bottom",
    },
  },
})

-- virtual text
dap_virtual_text.setup({
  enabled = true,
  enabled_commands = true,
  highlight_changed_variables = true,
  show_stop_reason = true,
})

-- auto open/close dapui
dap.listeners.after.event_initialized["dapui_config"] = function()
  dapui.open()
end
dap.listeners.before.event_terminated["dapui_config"] = function()
  dapui.close()
end
dap.listeners.before.event_exited["dapui_config"] = function()
  dapui.close()
end

-- codelldb ✔️修正后
dap.adapters.codelldb = {
  type = "server",
  port = "${port}",
  executable = {
    command = "/home/dsd/software/codelldb/extension/adapter/codelldb",
    args = { "--port", "${port}" },
  }
}

-- C/C++ config
dap.configurations.c = {
  {
    name = "Launch C",
    type = "codelldb",
    request = "launch",
    program = function()
      return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
    end,
    cwd = "${workspaceFolder}",
    stopOnEntry = false,
  },
}
dap.configurations.cpp = dap.configurations.c


-- 执行控制
vim.keymap.set("n", "<leader>dc", function() dap.continue() end, { desc = "DAP: continue 继续运行" })
vim.keymap.set("n", "<leader>dov", function() dap.step_over() end, { desc = "DAP: step over 单步跳过" })
vim.keymap.set("n", "<leader>di", function() dap.step_into() end, { desc = "DAP: step into 单步进入" })
vim.keymap.set("n", "<leader>dot", function() dap.step_out() end, { desc = "DAP: step out 跳出函数" })
vim.keymap.set("n", "<leader>dp", function() dap.pause() end, { desc = "DAP: pause 暂停运行程序" })

-- 会话控制
vim.keymap.set("n", "<leader>dt", function() dap.terminate() end, { desc = "DAP: terminate 终止调试" })
vim.keymap.set("n", "<leader>dT", function() dap.restart() end, { desc = "DAP: restart 重启调试会话" })
vim.keymap.set("n", "<leader>dR", function() dap.run_last() end, { desc = "DAP: run last 重新执行上次调试配置" })

-- 断点
vim.keymap.set("n", "<leader>db", function() dap.toggle_breakpoint() end, { desc = "DAP: toggle breakpoint 切换断点" })
vim.keymap.set("n", "<leader>dB", function() dap.set_breakpoint(vim.fn.input("Breakpoint condition: ")) end, { desc = "DAP: conditional breakpoint 条件断点" })
vim.keymap.set("n", "<leader>dl", function() dap.set_breakpoint(nil, nil, vim.fn.input("Log point message: ")) end, { desc = "DAP: log point 日志断点(不暂停)" })

-- REPL / Watch / DAP‑UI
vim.keymap.set("n", "<leader>dr", function() dap.repl.open() end, { desc = "DAP: open repl 打开调试控制台" })
vim.keymap.set("n", "<leader>dw", function() dapui.add_watch(vim.fn.input("Watch expression: ")) end, { desc = "DAP: add watch 添加观察表达式" })
vim.keymap.set("n", "<leader>dW", function() dapui.clear_watches() end, { desc = "DAP: clear watches 清空所有观察点" })
vim.keymap.set("n", "<leader>du", function() dapui.toggle() end, { desc = "DAP: toggle dap‑ui 开关dap‑ui面板" })
