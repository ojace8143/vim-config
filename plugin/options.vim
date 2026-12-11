" options
"
" Global editor options. Per-language indentation is NOT set here; it lives in
" ~/.vim/after/ftplugin/*.vim and goes through void#SetIndent().

" ── Files, undo, swap ──────────────────────────────────────────────────
" Persistent undo and per-user swap/backup directories, all under ~/.vim/
" (already created, and ignored by git — see ~/.vim/.gitignore).
set undofile
set undodir=~/.vim/undo//
set backupdir=~/.vim/backup//
set directory=~/.vim/swap//
set backupcopy=yes

" ── Indentation ────────────────────────────────────────────────────────
" 8 columns, hard spaces, everywhere by default. Language ftplugins override
" the width (2 for Lua, 4 for ZON) via void#SetIndent().
set tabstop=8
set shiftwidth=8
set softtabstop=8
set expandtab
set autoindent
set smartindent

" ── Line numbers ───────────────────────────────────────────────────────
set number
set relativenumber

" ── Searching ──────────────────────────────────────────────────────────
set incsearch
set hlsearch
set ignorecase
set smartcase

" ── Windows & UI ───────────────────────────────────────────────────────
set hidden
set mouse=
set scrolloff=5
set signcolumn=no
set laststatus=2
set splitright
set splitbelow
set showcmd
set wildmenu
set wildmode=longest:full,full
set shortmess+=I
set noerrorbells
set novisualbell
set updatetime=300
set timeoutlen=500
set pumheight=10

" ── Editing ────────────────────────────────────────────────────────────
set backspace=indent,eol,start
set clipboard=unnamedplus
set completeopt=menuone,noinsert,noselect
set sessionoptions-=options

" ── File browser ───────────────────────────────────────────────────────
" netrw ships with Vim and is the file explorer here; no plugin is
" installed and no configuration is required. `:Explore` / `:Vexplore`
" open it. (Left unconfigured on purpose so it behaves like stock Vim.)
