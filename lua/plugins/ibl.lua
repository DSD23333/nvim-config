vim.api.nvim_set_hl(0, "MyIndentLine", { fg = "#111111" })  -- 十六进制灰色
require("ibl").setup({
    indent = {
        char ='⎸',
        highlight = { "MyIndentLine" },
    },
    scope = { enabled = true },
})
