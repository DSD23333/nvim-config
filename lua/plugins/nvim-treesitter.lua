-- 保留 Verilog 和 SystemVerilog 各自的文件类型。
-- 同时覆盖常见的源文件与头文件扩展名。
vim.filetype.add({
  extension = {
    v = "verilog",
    vh = "verilog",
    sv = "systemverilog",
    svh = "systemverilog",
  },
})

-- 两种文件类型都使用同一个 systemverilog 解析器。
-- 对应 parser/systemverilog.so。
vim.treesitter.language.register("systemverilog", {
  "verilog",
  "systemverilog",
})

local languages = {
  "c",
  "cpp",
  "systemverilog",
  "html",
  "css",
  "lua",
  "vim",
  "vimdoc",
  "bash",
  "json",
  "markdown",
  "markdown_inline",
}

require("nvim-treesitter").setup({
  install_dir = vim.fn.stdpath("data") .. "/site",
})

-- 安装缺失的解析器；已经安装的不会重复安装。
require("nvim-treesitter").install(languages)

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("UserTreesitterHighlight", { clear = true }),
  pattern = {
    "c",
    "cpp",
    "verilog",
    "systemverilog",
    "html",
    "css",
    "lua",
    "vim",
    "help",
    "sh",
    "bash",
    "json",
    "markdown",
  },
  callback = function(event)
    -- verilog 和 systemverilog 在这里都会解析为 systemverilog。
    local lang = vim.treesitter.language.get_lang(event.match)
    if not lang then
      return
    end

    -- 首次启动时，解析器可能仍在异步安装。
    if not pcall(vim.treesitter.language.add, lang) then
      return
    end

    vim.treesitter.start(event.buf, lang)

    vim.bo[event.buf].indentexpr =
      "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
})
