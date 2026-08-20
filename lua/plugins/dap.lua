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

-- GDB adapter
dap.adapters.gdb = {
  type = "executable",
  command = "gdb",
  args = { "-i", "mi" }
}

-- C/C++ config
dap.configurations.c = {
  {
    name = "Launch (gdb)",
    type = "gdb",
    request = "launch",
    program = function()
      return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
    end,
    cwd = "${workspaceFolder}",
    stopAtBeginningOfMainSubprogram = true,
  },
}
dap.configurations.cpp = dap.configurations.c

-- keymaps
vim.keymap.set("n", "<F5>", function() dap.continue() end, {desc = "DAP continue"})
vim.keymap.set("n", "<F10>", function() dap.step_over() end, {desc = "DAP step over"})
vim.keymap.set("n", "<F11>", function() dap.step_into() end, {desc = "DAP step into"})
vim.keymap.set("n", "<F12>", function() dap.step_out() end, {desc = "DAP step out"})
vim.keymap.set("n", "<Leader>b", function() dap.toggle_breakpoint() end, {desc = "toggle breakpoint"})
vim.keymap.set("n", "<Leader>B", function() dap.set_breakpoint(vim.fn.input("Breakpoint condition: ")) end)
vim.keymap.set("n", "<Leader>lp", function() dap.set_breakpoint(nil, nil, vim.fn.input('Log point message: ')) end)
vim.keymap.set("n", "<Leader>dr", function() dap.repl.open() end)
vim.keymap.set("n", "<Leader>dl", function() dap.run_last() end)
vim.keymap.set("n", "<Leader>du", function() dapui.toggle() end, {desc = "toggle dap‑ui"})
