vim.api.nvim_set_hl(0, "MyIndentLine", {
  fg = "#737aa2",
  nocombine = true,
})

vim.api.nvim_set_hl(0, "MyIndentScope", {
  fg = "#a9b1d6",
  nocombine = true,
})

require("ibl").setup({
  indent = {
    char = "⎸",
    highlight = { "MyIndentLine" },
  },
  scope = {
    enabled = true,
    highlight = "MyIndentScope",
  },
})
