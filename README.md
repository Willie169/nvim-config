## nvim-config

My configuration for Neovim 0.12.0 or later. Part of it is derived from [LazyVim](https://github.com/LazyVim/LazyVim).

### Configuration Installation

Backp your configurations first.
```
curl -fsSL https://raw.githubusercontent.com/Willie169/nvim-config/refs/heads/main/install.sh | sh
```

### Full Installation

Backup your configurations first.
```
curl -fsSL https://raw.githubusercontent.com/Willie169/nvim-config/refs/heads/main/full-install.sh | bash
```
Please add the following to your `~/.bashrc`:
```
export PATH="${HOME}/.cargo/bin:${HOME}/eclipse.jdt.ls/bin:${HOME}/ktlsp/server/bin:${HOME}/.local/bin:${PATH:-}"
```
or use
```
curl -fsSL https://raw.githubusercontent.com/Willie169/nvim-config/refs/heads/main/full-install.sh | bash -s -- -a
```
to let the script add it for you.

Full installation installs
- [Neovim](https://github.com/neovim/neovim)
- [Pynvim](https://github.com/neovim/pynvim)
- [Neovim node.js client](https://github.com/neovim/node-client)
- [luarocks](https://github.com/luarocks/luarocks)
- [jsregexp](https://github.com/kmarius/jsregexp)
- [shellcheck](https://github.com/koalaman/shellcheck)
- [yazi](https://github.com/sxyazi/yazi)
- [ripgrep](https://github.com/burntsushi/ripgrep)
- [fzf](https://github.com/junegunn/fzf)
- [Jupytext](https://github.com/jupytext/jupytext)
- [bash-language-server](https://github.com/bash-lsp/bash-language-server)
- [clangd](https://github.com/llvm/llvm-project/tree/main/clang-tools-extra/clangd)
- [cmake-language-server](https://github.com/regen100/cmake-language-server)
- [dockerfile-language-server-nodejs](https://github.com/rcjsuen/dockerfile-language-server)
- [eclipse.jdt.ls](https://github.com/eclipse-jdtls/eclipse.jdt.ls)
- [gopls](https://github.com/golang/tools/tree/master/gopls)
- [ktlsp](https://codeberg.org/winlogon/ktlsp)
- [lua-language-server](https://github.com/LuaLS/lua-language-server)
- [marksman](https://github.com/artempyanykh/marksman)
- [perl-lsp](https://github.com/FractalBoy/perl-language-server)
- [pyright](https://github.com/microsoft/pyright)
- [quick-lint-js](https://github.com/quick-lint/quick-lint-js)
- [ra_ap_rust-analyzer](https://github.com/rust-lang/rust-analyzer)
- [superhtml](https://github.com/kristoff-it/superhtml)
- [texlab](https://github.com/latex-lsp/texlab)
- [verible](https://github.com/chipsalliance/verible)
- [vscode-langservers-extracted](https://github.com/hrsh7th/vscode-langservers-extracted)
- [yaml-language-server](https://github.com/redhat-developer/yaml-language-server)
- [clang-format](https://github.com/llvm/llvm-project/blob/main/clang/tools/clang-format)
- [latexindent.pl](https://github.com/cmhughes/latexindent.pl) ([latexindent-termux](https://github.com/Willie169/latexindent-termux) for Termux)
- [Prettier](https://github.com/prettier/prettier)
- [shfmt](https://github.com/mvdan/sh)
- [StyLua](https://github.com/JohnnyMorganz/StyLua)
- [black](https://github.com/psf/black)
- [words.txt of english-words at ~/.config/nvim/dictionary/words.txt](https://github.com/dwyl/english-words)
- Neovim configuration in this repo
- Except on Termux, [WordNet](https://wordnet.princeton.edu)

Debian derivatives on x86\_64 or AArch64 architecture with normal or root user are supported provided that the following executables are available:
- `apt`
- `brew`: can be installed with:
  ```
  [ "$EUID" -eq 0 ] && touch /.dockerenv
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv bash)"
  ```
- `cargo`: can be installed with:
  ```
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
  . "${HOME}"/.cargo/env
  ```
- `cargo-binstall`: can be installed with:
  ```
  curl -L --proto '=https' --tlsv1.2 -sSf https://raw.githubusercontent.com/cargo-bins/cargo-binstall/main/install-from-binstall-release.sh | bash
  ```
- `npm`: can be installed with:
  ```
  sudo apt install curl git jq libatomic1 -y
  NVM_VERSION=$(curl -fsSL "https://api.github.com/repos/nvm-sh/nvm/releases/latest" | jq -r '.tag_name')
  bash -c "curl -fsSL https://raw.githubusercontent.com/nvm-sh/nvm/$NVM_VERSION/install.sh | bash"
  export NVM_DIR="$HOME/.nvm"
  [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"                   # This loads nvm
  [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion" # This loads nvm bash_completion
  nvm install --lts
  ```
- `rustup`: can be installed with
  ```
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
  ```
- `uv`: can be installed with:
  ```
  curl -LsSf https://astral.sh/uv/install.sh | sh
  ```

Termux on AArch64 architecture is supported provided that the following executables are available:
- `apt`, `pkg`
- `cargo`: can be installed with:
  ```
  pkg install rust -y
  ```
- `npm`: can be installed with:
  ```
  pkg install nodejs-lts npm -y
  ```
- `uv`: can be installed with:
  ```
  pkg install libxml2 libxslt python python-ensurepip-wheels python-pip uv -y
  ```

Run `:checkhealth` in Neovim after installation and refer to the documentations of the plugins for other optional external software you may install.

This is also used in my [**ubuntu-setup**](https://github.com/Willie169/ubuntu-setup) and [**termux-sh**](https://github.com/Willie169/termux-sh) repos. You may check them out for my full setup.

### Configuration Update

```
sh ~/.config/nvim/update.sh
```

### Full Update

Full update updates all applications installed in full installation that is not managed by a package manager, including those installed with `cargo` and `cargo-binstall`, and updates Neovim configuration.
```
bash ~/.config/nvim/full-update.sh
```

### Customization

After you have installed the setup, put your customization in `~/.config/nvim/lua/config/my_configs.lua` and plugins in `~/.config/nvim/lua/plugins/`.

### Included Plugins

All of them are installed with [lazy.nvim](https://github.com/folke/lazy.nvim).

* [LuaSnip](https://github.com/L3MON4D3/LuaSnip)
* [blink.cmp](https://github.com/saghen/blink.cmp)
* [blink-cmp-dictionary](https://github.com/Kaiser-Yang/blink-cmp-dictionary)
* [bufferline.nvim](https://github.com/akinsho/bufferline.nvim)
* [bullets.vim](https://github.com/bullets-vim/bullets.vim)
* [catppuccin-nvim](https://github.com/catppuccin/nvim)
* [clever-f.vim](https://github.com/rhysd/clever-f.vim)
* [fcitx.vim](https://github.com/lilydjwg/fcitx.vim)
* [friendly-snippets](https://github.com/rafamadriz/friendly-snippets)
* [fzf-lua](https://github.com/ibhagwan/fzf-lua)
* [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim)
* [grug-far.nvim](https://github.com/MagicDuck/grug-far.nvim)
* [indent-blankline.nvim](https://github.com/lukas-reineke/indent-blankline.nvim)
* [jupytext.nvim](https://github.com/goerz/jupytext.nvim)
* [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim)
* [match-delimiter.nvim](https://github.com/Willie169/match-delimiter.nvim)
* [mini.ai](https://github.com/nvim-mini/mini.ai)
* [mini.icons](https://github.com/nvim-mini/mini.icons)
* [mini.surround](https://github.com/nvim-mini/mini.surround)
* [nvim-autopairs](https://github.com/windwp/nvim-autopairs)
* [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)
* [nvim-treesitter-textobjects](https://github.com/nvim-treesitter/nvim-treesitter-textobjects)
* [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)
* [nvim-ts-autotag](https://github.com/windwp/nvim-ts-autotag)
* [nvim-ts-context-commentstring](https://github.com/JoosepAlviste/nvim-ts-context-commentstring)
* [persistence.nvim](https://github.com/folke/persistence.nvim)
* [render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim)
* [sort.nvim](https://github.com/sQVe/sort.nvim)
* [termux-clipboard](https://github.com/Willie169/termux-clipboard)
* [trouble.nvim](https://github.com/folke/trouble.nvim)
* [vim-abolish](https://github.com/tpope/vim-abolish)
* [vim-suda](https://github.com/lambdalisue/vim-suda)
* [vimtex](https://github.com/lervag/vimtex)
* [which-key.nvim](https://github.com/folke/which-key.nvim)
* [yazi.nvim](https://github.com/mikavilpas/yazi.nvim)
* [zhuyin-pinyin.nvim](https://github.com/Willie169/zhuyin-pinyin.nvim)

### Vim

Refer to my [vim-config](https://github.com/Willie169/nvim-config) repo for my Vim configuration.

