# nvim-dotfile

一套使用 Lua 编写的 Neovim 配置，不依赖 lazy.nvim、packer.nvim 或 Mason。插件通过 Neovim 原生的 `packages` 机制加载，语言服务器后端单独安装在系统中。

## 功能

- LSP 与自动补全：C、C++、SystemVerilog、HTML、CSS。
- 片段：LuaSnip + friendly-snippets。
- 语法解析：nvim-treesitter。
- 文件树、模糊搜索、Git 标记、缓冲区栏、状态栏、缩进参考线、浮动终端和 TODO 高亮。

## 1. 环境要求

### Neovim

需要 **Neovim 0.11.3 或更新版本**：

```bash
nvim --version
```

Debian 13 官方软件源中的 Neovim 0.10.4 不能运行这份配置，请先升级。可从 [Neovim 官方 Releases](https://github.com/neovim/neovim/releases) 安装对应平台的预编译版本，并确保最终的 `nvim` 位于 `PATH` 中。

### Debian 13 基础软件

```bash
sudo apt update
sudo apt install git curl build-essential clangd clang-tidy nodejs npm ripgrep
```

用途如下：

| 软件 | 用途 |
| --- | --- |
| `git`、`curl` | 下载配置、插件和解析器 |
| `build-essential` | 编译 Tree-sitter 解析器 |
| `clangd` | C/C++ 语言服务器 |
| `clang-tidy` | C/C++ 静态检查；配置也启用了 clangd 的 `--clang-tidy` |
| `nodejs`、`npm` | 安装 HTML/CSS 语言服务器 |
| `ripgrep` | Telescope 的 `<Space>fg` 全文搜索 |

系统剪贴板还需要按会话类型安装一个工具：

```bash
# Wayland
sudo apt install wl-clipboard

# X11（与上一项按实际情况二选一）
sudo apt install xclip
```

界面图标不是功能必需品，但若想正常显示文件图标，建议在终端中配置 Nerd Font。

## 2. 安装本配置

配置必须放在 `~/.config/nvim/`。如果已有配置，请先备份：

```bash
mv ~/.config/nvim ~/.config/nvim.bak
```

然后克隆仓库：

```bash
git clone https://github.com/DSD23333/nvim-dotfile.git ~/.config/nvim
```

如果使用的是压缩包，请解压后把 `init.lua`、`lua/` 和 `README.md` 放到 `~/.config/nvim/`，最终结构应为：

```text
~/.config/nvim/
├── init.lua
├── README.md
└── lua/
    ├── core/
    │   ├── keymaps.lua
    │   └── options.lua
    └── plugins/
        ├── cmp.lua
        ├── lsp.lua
        └── ...
```

## 3. 克隆 Neovim 插件

所有插件统一克隆到：

```text
~/.local/share/nvim/site/pack/dotfiles/start/
```

`start/` 中的插件会由 `init.lua` 里的 `packloadall` 提前加载，因此后面的 `require()` 可以找到它们。不要把插件克隆到 `~/.config/nvim/lua/`。

下面是一整段可直接在 Bash 中执行的命令。已经存在的目录会跳过，不会自动覆盖：

```bash
PACK_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/nvim/site/pack/dotfiles/start"
mkdir -p "$PACK_DIR"

clone_plugin() {
  name="$1"
  repo="$2"
  branch="${3:-}"

  if [ -d "$PACK_DIR/$name" ]; then
    printf '已存在，跳过：%s\n' "$name"
    return 0
  fi

  if [ -n "$branch" ]; then
    git clone --depth 1 --branch "$branch" "$repo" "$PACK_DIR/$name"
  else
    git clone --depth 1 "$repo" "$PACK_DIR/$name"
  fi
}

# LSP 默认服务器配置
clone_plugin nvim-lspconfig https://github.com/neovim/nvim-lspconfig.git

# 补全、路径、缓冲区与片段
clone_plugin nvim-cmp https://github.com/hrsh7th/nvim-cmp.git
clone_plugin cmp-nvim-lsp https://github.com/hrsh7th/cmp-nvim-lsp.git
clone_plugin cmp-buffer https://github.com/hrsh7th/cmp-buffer.git
clone_plugin cmp-path https://github.com/hrsh7th/cmp-path.git
clone_plugin LuaSnip https://github.com/L3MON4D3/LuaSnip.git
clone_plugin cmp_luasnip https://github.com/saadparwaiz1/cmp_luasnip.git
clone_plugin friendly-snippets https://github.com/rafamadriz/friendly-snippets.git

# Tree-sitter：这里必须固定 master 分支，不能使用不兼容的 main 分支
clone_plugin nvim-treesitter https://github.com/nvim-treesitter/nvim-treesitter.git master

# Telescope 与 TODO 共用 plenary
clone_plugin plenary.nvim https://github.com/nvim-lua/plenary.nvim.git
clone_plugin telescope.nvim https://github.com/nvim-telescope/telescope.nvim.git
clone_plugin todo-comments.nvim https://github.com/folke/todo-comments.nvim.git

# 文件树、界面、Git 与终端
clone_plugin nvim-web-devicons https://github.com/nvim-tree/nvim-web-devicons.git
clone_plugin nvim-tree.lua https://github.com/nvim-tree/nvim-tree.lua.git
clone_plugin bufferline.nvim https://github.com/akinsho/bufferline.nvim.git
clone_plugin lualine.nvim https://github.com/nvim-lualine/lualine.nvim.git
clone_plugin gitsigns.nvim https://github.com/lewis6991/gitsigns.nvim.git
clone_plugin indent-blankline.nvim https://github.com/lukas-reineke/indent-blankline.nvim.git
clone_plugin toggleterm.nvim https://github.com/akinsho/toggleterm.nvim.git
```

> **Tree-sitter 分支说明：** 本配置使用 `nvim-treesitter.configs`，所以必须克隆锁定兼容接口的 `master` 分支。其默认 `main` 分支采用了另一套 API，不能直接替换。

首次启动时，配置会安装 `c`、`cpp`、`verilog`、`html`、`css` 等解析器；这也是前面需要 C 编译器的原因：

```bash
nvim
```

## 4. 安装语言服务器后端

插件只是 Neovim 与语言服务器之间的客户端/配置，**不会自动安装后端**。

| 语言 | 配置名称 | 必须安装的可执行程序 |
| --- | --- | --- |
| C / C++ | `clangd` | `clangd` |
| SystemVerilog | `slang_server` | `slang-server` |
| HTML | `html` | `vscode-html-language-server` |
| CSS / SCSS / Less | `cssls` | `vscode-css-language-server` |

### C / C++：clangd

前面的 APT 命令已经包含：

```bash
sudo apt install clangd
clangd --version
```

对于实际项目，建议提供 `compile_commands.json`，否则 clangd 可能无法正确识别项目参数、头文件路径和宏。

CMake 项目可这样生成：

```bash
cmake -S . -B build -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
ln -s build/compile_commands.json compile_commands.json
```

配置默认禁用了自动插入头文件（`--header-insertion=never`），避免接受补全时意外修改 include 列表。

### SystemVerilog：slang-server

从 [hudson-trading/slang-server Releases](https://github.com/hudson-trading/slang-server/releases) 下载并安装对应系统的版本，然后确保二进制有执行权限。

本配置按以下顺序查找：

1. `PATH` 中的 `slang-server`。
2. `~/software/slang-server/slang-server`。

因此可以任选一种方式：

```bash
# 方式一：把 slang-server 所在目录加入 PATH。
command -v slang-server

# 方式二：保留在本配置会探测的本地路径。
test -x ~/software/slang-server/slang-server && echo "slang-server 可执行"
```

如果把二进制放在其他位置，请将 `lua/plugins/lsp.lua` 中的 `local_server` 改成实际路径，或者创建一个指向它的 `~/.local/bin/slang-server` 链接并确保 `~/.local/bin` 在 `PATH` 中。

### HTML / CSS：vscode-langservers-extracted

一个 NPM 包同时提供 HTML 和 CSS 两个后端：

```bash
sudo npm install -g vscode-langservers-extracted

vscode-html-language-server --version
vscode-css-language-server --version
```

如果全局 NPM 的 bin 目录不在 `PATH` 中，Neovim 仍然找不到服务器；应根据 `npm prefix -g` 的输出配置 `PATH`。

## 5. 项目根目录

`vim.lsp.enable()` 只有在文件类型匹配并识别到项目根目录后才会启动对应服务器。常用根目录标记如下：

| 服务器 | 常见根目录标记 |
| --- | --- |
| clangd | `.clangd`、`compile_commands.json`、`compile_flags.txt`、`.git` |
| slang_server | `.slang`、`.git` |
| html / cssls | `package.json`、`.git` |

如果打开孤立文件后 LSP 没有启动，请先检查项目根目录标记，而不是先检查补全插件。

## 6. 检查与故障排查

打开一个项目内的源文件，例如：

```bash
nvim main.cpp
```

然后在 Neovim 中执行：

```vim
:checkhealth vim.lsp
:lua vim.print(vim.lsp.get_clients({ bufnr = 0 }))
```

第二条命令应列出当前 buffer 已连接的服务器。如果没有列出任何客户端，依次检查：

1. `nvim --version` 是否为 0.11.3+。
2. 文件类型是否正确：`:set filetype?`。
3. 项目根目录标记是否存在。
4. 后端是否可执行：`clangd --version`、`slang-server --version` 等。
5. 插件目录是否为 `~/.local/share/nvim/site/pack/dotfiles/start/`。
6. 打开 C/C++、SystemVerilog、HTML 或 CSS 文件时，LSP 日志中的具体错误。

也可以在终端集中检查后端：

```bash
command -v clangd
command -v slang-server
command -v vscode-html-language-server
command -v vscode-css-language-server
```

其中 `slang-server` 使用本地回退路径时，`command -v slang-server` 为空并不一定表示配置无法使用，还要检查 `~/software/slang-server/slang-server`。

## 7. 常用按键

Leader 键是空格。

### 补全与片段

| 按键 | 功能 |
| --- | --- |
| `Ctrl + Space` | 手动触发补全 |
| `Tab` / `Shift + Tab` | 上下选择补全项，或在片段占位符间跳转 |
| `Enter` | 确认补全 |
| `Ctrl + e` | 关闭补全 |
| `Ctrl + b` / `Ctrl + f` | 滚动补全文档 |

### LSP（仅在服务器 attach 后）

| 按键 | 功能 |
| --- | --- |
| `gd` | 跳转到定义 |
| `gD` | 跳转到声明 |
| `gi` | 跳转到实现 |
| `gr` | 查找引用 |
| `K` | 悬浮文档 |
| `<Space>rn` | 重命名符号 |
| `<Space>ca` | 代码操作 |
| `[d` / `]d` | 上一个/下一个诊断 |
| `<Space>e` | 显示当前行诊断 |

### 其他

| 按键 | 功能 |
| --- | --- |
| `<Space>w` | 开关文件树 |
| `<Space>ff` | 查找文件 |
| `<Space>fg` | 全文搜索，需要 ripgrep |
| `<Space>fb` | 查找缓冲区 |
| `<Space>fh` | 搜索帮助 |
| `Alt + m` | 开关浮动终端 |
| `H` / `L` | 上一个/下一个缓冲区 |
| `Q` | 关闭当前缓冲区 |

## 8. 更新

更新本配置：

```bash
git -C ~/.config/nvim pull
```

更新所有通过上述方法安装的插件：

```bash
PACK_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/nvim/site/pack/dotfiles/start"
for dir in "$PACK_DIR"/*; do
  if [ -d "$dir/.git" ]; then
    printf '\n更新 %s\n' "$dir"
    git -C "$dir" pull --ff-only
  fi
done
```

更新 nvim-treesitter 后，在 Neovim 中执行 `:TSUpdate` 更新解析器。语言服务器后端需要通过 APT、NPM 或其发布页面单独更新。
