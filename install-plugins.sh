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
  git@github.com:nvim-lua/plenary.nvim.git \
  git@github.com:nvim-telescope/telescope.nvim.git \
  git@github.com:folke/todo-comments.nvim.git \
  git@github.com:nvim-tree/nvim-web-devicons.git \
  git@github.com:nvim-tree/nvim-tree.lua.git \
  git@github.com:akinsho/bufferline.nvim.git \
  git@github.com:lewis6991/gitsigns.nvim.git \
  git@github.com:lukas-reineke/indent-blankline.nvim.git \
  git@github.com:akinsho/toggleterm.nvim.git
do
  name="${repo##*/}"
  name="${name%.git}"

  if [ -d "$name" ]; then
    printf '已存在，跳过：%s\n' "$name"
  else
    git clone --depth 1 "$repo" "$name"
  fi
done

# nvim-treesitter 必须使用 master 分支
if [ -d "nvim-treesitter" ]; then
  printf '已存在，跳过：nvim-treesitter\n'
else
  git clone --depth 1 --branch master \
    git@github.com:nvim-treesitter/nvim-treesitter.git \
    nvim-treesitter
fi
