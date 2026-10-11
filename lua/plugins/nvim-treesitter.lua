require'nvim-treesitter'.setup {
  ensure_installed = { "vim", "help", "bash",  "verilog","c", "cpp",
  "javascript", "json", "lua", "python", "typescript",
  "tsx", "css", "rust", "markdown", "markdown_inline" }, -- one of "all" or a list of languages

  highlight = { enable = true },
  indent = { enable = true },

}
