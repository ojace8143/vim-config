# vim-config

my vim configuration, tuned for sh, c and other languages

## use
clone, and install submodules
```
git clone https://github.com/ojace8143/vim-config ~/.vim
git -C ~/.vim submodule update --init --recursive
```
to update:
```
git -C ~/.vim pull --recurse-submodules
```


## layout
```
.
├── README.md
├── after
│   ├── ftplugin
│   │   ├── asm.vim
│   │   ├── bash.vim
│   │   ├── c.vim
│   │   ├── cpp.vim
│   │   ├── lua.vim
│   │   ├── sh.vim
│   │   ├── typescript.vim
│   │   ├── typescriptreact.vim
│   │   ├── vim.vim
│   │   ├── zig.vim
│   │   └── zon.vim
│   └── syntax
│       └── zon.vim
├── autoload
│   └── void.vim
├── colors
│   └── rice.vim (my vim colorscheme, you can change to whatever you want)
├── pack
│   └── plugins (contains git submodules for all plugins)
├── plugin
│   ├── colors.vim
│   ├── filetypes.vim
│   ├── keymaps.vim
│   └── options.vim
└── vimrc
```

## plugins
* [vim-fugitive](https://github.com/tpope/vim-fugitive)
* [vim-surround](https://github.com/tpope/vim-surround)
* [vim-commentary](https://github.com/tpope/vim-commentary)
* [zig.vim](https://github.com/ziglang/zig.vim)
* [vim-shellcheck](https://github.com/itspriddle/vim-shellcheck)
* [fzf.vim](https://github.com/junegunn/fzf.vim) (from system package)

## keymaps
'<leader>' is space.
| keys | action |
|---|---|
| `<leader>rb` | build the project (make and zig projects)|
| `<leader>rr` | run the project (zig only) |
| `<leader>rt` | test the project (zig only)|
| `<leader>n` | clear search highlight |
| `<leader>t` | open a terminal in a bottom split |
| `gc` | toggle comments (vim-commentary) |
| `gb` | open a shellcheck error on github (in quickfix or location list) |

## deps
* shellcheck
* fzf
* clang-format (optional)
