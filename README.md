# nvim-dotfile（Debian 分支）

一套面向 Debian 13 的 Neovim Lua 配置。当前使用 **Neovim 0.13**、原生 `packages` 插件加载机制和 `nvim-treesitter` 的 `main` 分支，不依赖 lazy.nvim、packer.nvim 或 Mason。

## 功能

- LSP 与自动补全：C、C++、Verilog、SystemVerilog、HTML、CSS。
- 片段：LuaSnip + friendly-snippets。
- 自动括号：nvim-autopairs，并与 nvim-cmp 集成。
- 语法解析：nvim-treesitter `main`。
- 配色：Tokyo Night，当前启用 `tokyonight-storm`。
- 文件树、模糊搜索、Git 标记、缓冲区栏、缩进参考线、浮动终端和 TODO 高亮。

## 1. 环境要求

### Neovim

需要 **Neovim 0.12.0 或更新版本**，当前配置面向 Neovim 0.13：

```bash
nvim --version
```

Debian 13 官方软件源中的 Neovim 0.10.4 不能运行这份配置。请从 [Neovim 官方 Releases](https://github.com/neovim/neovim/releases) 安装对应平台的预编译版本，并确保最终的 `nvim` 位于 `PATH` 中。

> Neovim 0.12+ 必须搭配 nvim-treesitter 的 `main` 分支。旧的 `master` 分支只用于兼容 Neovim 0.11，不能混用。

### Debian 13 基础软件

```bash
sudo apt update
sudo apt install git curl tar build-essential clangd clang-tidy nodejs npm ripgrep
```

| 软件 | 用途 |
| --- | --- |
| `git`、`curl`、`tar` | 下载配置、插件和解析器 |
| `build-essential` | 提供 C 编译器，用于编译 Tree-sitter 解析器 |
| `clangd` | C/C++ 语言服务器 |
| `clang-tidy` | C/C++ 静态检查；clangd 配置启用了 `--clang-tidy` |
| `nodejs`、`npm` | 安装 HTML/CSS 语言服务器 |
| `ripgrep` | Telescope 的 `<Space>fg` 全文搜索 |

Tree-sitter 的 `main` 分支还需要 **tree-sitter-cli 0.26.1 或更新版本**。安装方式参见 [tree-sitter-cli 官方说明](https://github.com/tree-sitter/tree-sitter/blob/master/crates/cli/README.md)，不要通过 NPM 安装。安装后检查：

```bash
tree-sitter --version
cc --version
```

系统剪贴板还需要按会话类型安装一个工具：

```bash
# Wayland
sudo apt install wl-clipboard

# X11（与上一项按实际情况二选一）
sudo apt install xclip
```

文件图标需要 Nerd Font。请在**运行终端的本地机器**上安装字体，将终端字体设为对应的 Nerd Font Mono，并重启终端。仅让服务器上的 `fc-list` 检测到字体并不足以让终端显示图标。

## 2. 安装本配置

配置放在 `~/.config/nvim/`。如果已有配置，请先备份：

```bash
mv ~/.config/nvim ~/.config/nvim.bak
```

克隆远程 `debian` 分支：

```bash
git clone --branch debian --single-branch \
  git@github.com:DSD23333/nvim-dotfile.git \
  ~/.config/nvim
```

最终目录结构如下：

```text
~/.config/nvim/
├── init.lua
├── install-plugins.sh
├── README.md
└── lua/
    ├── core/
    │   ├── keymaps.lua
    │   └── options.lua
    └── plugins/
        ├── autopairs.lua
        ├── cmp.lua
        ├── lsp.lua
        ├── nvim-treesitter.lua
        ├── tokyonight.lua
        └── ...
```

## 3. 克隆 Neovim 插件

所有插件统一放在：

```text
~/.local/share/nvim/site/pack/dotfiles/start/
```

`init.lua` 中的 `packloadall` 会提前加载这些插件，因此后续 `require()` 可以直接找到它们。不要把插件克隆到 `~/.config/nvim/lua/`。

以下命令使用 SSH。请先确保本机 SSH 公钥已经添加到 GitHub，并通过 `ssh -T git@github.com` 检查认证。已经存在的插件目录会跳过，不会自动覆盖。

```bash
PACK_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/nvim/site/pack/dotfiles/start"
mkdir -p "$PACK_DIR"
cd "$PACK_DIR" || exit 1

for repo in \
  git@github.com:neovim/nvim-lspconfig.git \
  git@github.com:hrsh7th/nvim-cmp.git \
  git@github.com:hrsh7th/cmp-nvim-lsp.git \
  git@github.com:hrsh7th/cmp-buffer.git \
  git@github.com:hrsh7th/cmp-path.git \
  git@github.com:L3MON4D3/LuaSnip.git \
  git@github.com:saadparwaiz1/cmp_luasnip.git \
  git@github.com:rafamadriz/friendly-snippets.git \
  git@github.com:windwp/nvim-autopairs.git \
  git@github.com:nvim-lua/plenary.nvim.git \
  git@github.com:nvim-telescope/telescope.nvim.git \
  git@github.com:folke/todo-comments.nvim.git \
  git@github.com:nvim-tree/nvim-web-devicons.git \
  git@github.com:nvim-tree/nvim-tree.lua.git \
  git@github.com:akinsho/bufferline.nvim.git \
  git@github.com:lewis6991/gitsigns.nvim.git \
  git@github.com:lukas-reineke/indent-blankline.nvim.git \
  git@github.com:akinsho/toggleterm.nvim.git \
  git@github.com:folke/tokyonight.nvim.git
do
  name="${repo##*/}"
  name="${name%.git}"

  if [ -d "$name" ]; then
    printf '已存在，跳过：%s\n' "$name"
  else
    git clone --depth 1 "$repo" "$name"
  fi
done

# Neovim 0.12+ 使用 main 分支。
if [ -d "nvim-treesitter" ]; then
  printf '已存在，请确认 nvim-treesitter 使用 main 分支\n'
else
  git clone --depth 1 --branch main \
    git@github.com:nvim-treesitter/nvim-treesitter.git \
    nvim-treesitter
fi
```

如果 `nvim-treesitter` 目录已经存在，检查其分支：

```bash
git -C "$PACK_DIR/nvim-treesitter" branch --show-current
```

输出应为：

```text
main
```

首次启动时，配置会异步安装缺失的解析器：

```bash
nvim
```

等待安装完成后重启 Neovim。更新插件或解析器后，可在 Neovim 中执行 `:TSUpdate`。

## 4. Verilog 与 SystemVerilog

当前 `main` 分支使用名为 **`systemverilog`** 的 Tree-sitter 解析器，对应文件为：

```text
parser/systemverilog.so
```

扩展名、文件类型和解析器的对应关系如下：

| 扩展名 | Neovim 文件类型 | Tree-sitter 解析器 |
| --- | --- | --- |
| `.v`、`.vh` | `verilog` | `systemverilog` |
| `.sv`、`.svh` | `systemverilog` | `systemverilog` |

因此，`.v` 和 `.sv` 不需要两个不同的解析器，也不要通过重命名 `.so` 文件制造一个 `verilog.so`。

打开文件后可检查：

```vim
:set filetype?
:lua vim.print(vim.treesitter.language.get_lang(vim.bo.filetype))
:lua vim.print(vim.api.nvim_get_runtime_file("parser/systemverilog.*", true))
```

无论当前文件类型是 `verilog` 还是 `systemverilog`，第二条命令都应输出 `systemverilog`。

LSP 方面，`slang_server` 的默认配置同时支持 `verilog` 和 `systemverilog`，两种文件都会使用同一个 `slang-server` 后端。

## 5. 安装语言服务器后端

插件只负责 Neovim 与语言服务器之间的配置和通信，**不会自动安装语言服务器后端**。

| 语言 | 配置名称 | 必须安装的可执行程序 |
| --- | --- | --- |
| C / C++ | `clangd` | `clangd` |
| Verilog / SystemVerilog | `slang_server` | `slang-server` |
| HTML | `html` | `vscode-html-language-server` |
| CSS / SCSS / Less | `cssls` | `vscode-css-language-server` |

### C / C++：clangd

基础 APT 命令已经包含 clangd：

```bash
sudo apt install clangd
clangd --version
```

对于实际项目，建议提供 `compile_commands.json`，否则 clangd 可能无法正确识别编译参数、头文件路径和宏。

CMake 项目可这样生成：

```bash
sudo apt install cmake
cmake -S . -B build -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
ln -s build/compile_commands.json compile_commands.json
```

当前配置使用后台索引和 clang-tidy，并禁用了自动插入头文件：

```text
--background-index
--clang-tidy
--header-insertion=never
```

### Verilog / SystemVerilog：slang-server

从 [hudson-trading/slang-server Releases](https://github.com/hudson-trading/slang-server/releases) 下载对应系统的版本，并确保二进制有执行权限。

配置按以下顺序查找：

1. `PATH` 中的 `slang-server`。
2. `~/software/slang-server/slang-server`。

检查方式：

```bash
# 方式一：位于 PATH 中。
command -v slang-server

# 方式二：使用配置中的本地回退路径。
test -x ~/software/slang-server/slang-server && echo "slang-server 可执行"
```

如果二进制位于其他位置，可以修改 `lua/plugins/lsp.lua` 中的 `local_server`，或者在 `~/.local/bin/slang-server` 创建指向实际二进制的链接，并确保 `~/.local/bin` 已加入 `PATH`。

### HTML / CSS：vscode-langservers-extracted

一个 NPM 包同时提供 HTML 和 CSS 后端：

```bash
sudo npm install -g vscode-langservers-extracted

vscode-html-language-server --version
vscode-css-language-server --version
```

如果全局 NPM 的 bin 目录不在 `PATH` 中，Neovim 仍然找不到服务器。可根据 `npm prefix -g` 的输出配置 `PATH`。

## 6. 项目根目录与 LSP 检查

`vim.lsp.enable()` 只有在文件类型匹配并识别到项目根目录后，才会启动对应服务器。常用根目录标记如下：

| 服务器 | 常见根目录标记 |
| --- | --- |
| `clangd` | `.clangd`、`compile_commands.json`、`compile_flags.txt`、`.git` |
| `slang_server` | `.slang`、`.git` |
| `html` / `cssls` | `package.json`、`.git` |

如果打开孤立文件后 LSP 没有启动，先检查项目根目录标记，再检查补全插件。

打开项目中的源文件后执行：

```vim
:checkhealth vim.lsp
:lua vim.print(vim.lsp.get_clients({ bufnr = 0 }))
```

第二条命令应列出当前 buffer 已连接的服务器。也可以在终端集中检查后端：

```bash
command -v clangd
command -v slang-server
command -v vscode-html-language-server
command -v vscode-css-language-server
```

如果 `slang-server` 使用本地回退路径，`command -v slang-server` 没有输出并不一定表示配置失败，还要检查 `~/software/slang-server/slang-server` 是否存在且可执行。

## 7. 常用按键

Leader 键是空格。

### 补全、片段与括号

| 按键 | 功能 |
| --- | --- |
| `Ctrl + Space` | 手动触发补全 |
| `Tab` / `Shift + Tab` | 上下选择补全项，或在片段占位符间跳转 |
| `Enter` | 确认补全 |
| `Ctrl + e` | 关闭补全 |
| `Ctrl + b` / `Ctrl + f` | 滚动补全文档 |

输入 `(`、`[`、`{` 等字符时，nvim-autopairs 会自动补齐配对符号。

### LSP（仅在服务器 attach 后）

| 按键 | 功能 |
| --- | --- |
| `gd` | 跳转到定义 |
| `gD` | 跳转到声明 |
| `gi` | 跳转到实现 |
| `gr` | 查找引用 |
| `d` | 显示悬浮文档 |
| `<Space>rn` | 重命名符号 |
| `<Space>ca` | 代码操作 |
| `[d` / `]d` | 上一个/下一个诊断 |
| `<Space>e` | 显示当前行诊断 |

> 当前配置把普通模式的 `d` 用作悬浮文档，这会覆盖 Vim 默认的删除操作符。如果需要保留 `d` 的删除功能，请在 `lua/plugins/lsp.lua` 中将悬浮文档改到其他按键。

### 移动、窗口与缓冲区

| 按键 | 功能 |
| --- | --- |
| `J` / `K` | 向下/向上移动 10 行 |
| `H` / `L` | 上一个/下一个缓冲区 |
| `Q` | 关闭当前缓冲区 |
| `W` | 保存文件 |
| `<Space>h/j/k/l` | 在窗口间移动 |
| `<Space>sv` / `<Space>sh` | 垂直/水平拆分窗口 |
| `<Space>nh` | 取消搜索高亮 |
| `<Space>rs` | 重新加载 `init.lua` |

插入模式中，`jk`、`jj`、`kk` 都可退出到普通模式。

### 文件与搜索

| 按键 | 功能 |
| --- | --- |
| `<Space>w` | 开关文件树 |
| `<Space>ff` | 查找文件 |
| `<Space>fg` | 全文搜索，需要 ripgrep |
| `<Space>fb` | 查找缓冲区 |
| `<Space>fh` | 搜索帮助 |
| `<Space>fp` | 显示当前文件绝对路径 |
| `Alt + m` | 开关浮动终端 |

## 8. 常见问题

### 打开 Markdown 时出现 `attempt to call method 'range' (a nil value)`

通常是 Neovim 0.12+ 仍在加载旧 `master` 分支的 nvim-treesitter 查询。检查：

```bash
git -C "${XDG_DATA_HOME:-$HOME/.local/share}/nvim/site/pack/dotfiles/start/nvim-treesitter" \
  branch --show-current
```

应输出 `main`。如果目录曾经是旧分支，建议备份后重新克隆，再执行 `:TSUpdate`。

当前 buffer 可临时停止 Tree-sitter：

```vim
:lua vim.treesitter.stop(0)
```

这只是临时规避，仍需修正插件分支。

### Verilog / SystemVerilog 没有高亮

依次检查：

```vim
:set filetype?
:lua vim.print(vim.treesitter.language.get_lang(vim.bo.filetype))
:InspectTree
```

文件类型应为 `verilog` 或 `systemverilog`，解析器名称应为 `systemverilog`。如果解析器正常但文字几乎全是同一种颜色，再检查当前是否成功启用了 `tokyonight-storm`：

```vim
:colorscheme
```

### Tree-sitter 解析器没有安装成功

检查 CLI 和编译器：

```bash
tree-sitter --version
cc --version
```

`tree-sitter-cli` 需要 0.26.1+。首次启动时安装是异步进行的，等待安装完成后重启 Neovim。

### 图标是方框或乱码

这不是 LSP 或 Tree-sitter 的问题。请确认：

1. 终端本地已经安装 Nerd Font。
2. 终端实际选择了对应的 Nerd Font Mono。
3. 修改字体后已重启终端。
4. 通过 SSH 使用时，字体安装在本地终端机器，而不只是服务器。

## 9. 更新

更新本配置的 `debian` 分支：

```bash
git -C ~/.config/nvim pull --ff-only origin debian
```

更新所有通过原生 `packages` 方式安装的插件：

```bash
PACK_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/nvim/site/pack/dotfiles/start"
for dir in "$PACK_DIR"/*; do
  if [ -d "$dir/.git" ]; then
    printf '\n更新 %s\n' "$dir"
    git -C "$dir" pull --ff-only
  fi
done
```

更新 nvim-treesitter 后，在 Neovim 中执行：

```vim
:TSUpdate
```

语言服务器后端需要通过 APT、NPM 或其发布页面单独更新。
