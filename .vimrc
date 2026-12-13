" ~/.vimrc — entry point.

set nocompatible
filetype plugin indent on
syntax enable

" Provides :Man and :ManReload so a man page can be opened directly, e.g.
" `:Man printf`. Vim does not define :Man by default.
runtime ftplugin/man.vim
