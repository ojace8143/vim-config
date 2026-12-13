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

" Pick up files rewritten on disk (zig fmt, git checkout) and prompt instead
" of erroring when a buffer has unsaved changes.
set autoread
set confirm

" ── Indentation ────────────────────────────────────────────────────────
" 8 columns, hard spaces, everywhere by default. Language ftplugins override
" the width (2 for Lua, 4 for ZON) via void#SetIndent().
set tabstop=8
set shiftwidth=8
set softtabstop=8
" smartindent is deliberately NOT set: `filetype indent on` plus each
" language's cindent/ftplugin already handle indentation, and smartindent is
" the usual cause of '#' being re-indented in C. shiftround keeps >> and <<
" snapping to whole shiftwidth steps instead of drifting off-grid.
set expandtab
set autoindent
set shiftround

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
set sidescrolloff=5
set signcolumn=no
set laststatus=3
set splitright
set splitbelow
set showcmd
set wildmenu
set wildmode=longest:full,full
set shortmess+=I
set belloff=all
set updatetime=300
set timeoutlen=500
" Esc must not wait for the 500ms timeoutlen above.
set ttimeoutlen=10
set pumheight=10

" Hide the '~' filler below the buffer and draw splits with a box character.
set fillchars=eob:\ ,vert:│

" Highlight only the line-number cell of the current line.
set cursorline
set cursorlineopt=number

" Briefly flash the matching bracket, and show a column at the same width as
" the ColumnLimit used by the C/C++ clang-format style.
set showmatch
set matchtime=2
set colorcolumn=120

" ── Editing ────────────────────────────────────────────────────────────
set backspace=indent,eol,start
set clipboard=unnamedplus
set completeopt=menuone,noinsert,noselect
set sessionoptions-=options

" Ctrl-A/Ctrl-B on 010 should count in decimal, not octal (0x/0b still work).
set nrformats-=octal

" Stop highlighting extremely long lines.
set synmaxcol=300

" listchars is set but 'list' stays OFF; run :set list to show tabs and
" trailing whitespace with these characters.
set listchars=tab:»·,trail:·,nbsp:␣

" Better :diffthis / vimdiff.
set diffopt+=internal,algorithm:histogram,linematch:60,indent-heuristic

" ── File browser ───────────────────────────────────────────────────────
" netrw ships with Vim and is the file explorer here; no plugin is
" installed and no configuration is required. `:Explore` / `:Vexplore`
" open it. (Left unconfigured on purpose so it behaves like stock Vim.)
