" options. indentation is per language, see after/ftplugin/.

" files, undo, swap (all under ~/.vim, ignored by git).
" empty dirs cannot be tracked by git, so create them on first run.
for s:dir in ["undo", "swap", "backup"]
	let s:path = expand("~/.vim") . "/" . s:dir
	if !isdirectory(s:path)
		silent! call mkdir(s:path, "p")
	endif
endfor

set undofile
set undodir=~/.vim/undo//
set backupdir=~/.vim/backup//
set directory=~/.vim/swap//
set backupcopy=yes

" reload files changed on disk, and prompt on unsaved changes.
set autoread
set confirm

" indentation: 8 columns, spaces. ftplugins override per language.
set tabstop=8
set shiftwidth=8
set softtabstop=8
" no smartindent: it re-indents '#' in c. shiftround keeps >> on the grid.
set expandtab
set autoindent
set shiftround

" line numbers
set number
set relativenumber

" searching
set incsearch
set hlsearch
set ignorecase
set smartcase

" windows and ui
set hidden
set mouse=
set scrolloff=5
set sidescrolloff=5
" auto: reserve the sign column only when signs exist (vim-gitgutter).
set signcolumn=auto
set laststatus=2
set splitright
set splitbelow
set showcmd
set wildmenu
set wildmode=longest:full,full
set shortmess+=I
set belloff=all
set updatetime=300
" mapping delay. also how long the terminal <Esc><Esc> mapping waits for
" the second key, so keep Vim's default 1s.
set timeoutlen=1000
" key code delay: keeps Esc responsive in normal mode.
set ttimeoutlen=10
" foot (and other kitty-protocol terminals) encode Esc as CSI-u, which Vim
" does not match against terminal-mode <Esc> mappings. Use legacy encoding;
" re-setting 'term' is what makes the change take effect.
set keyprotocol=
let &term = &term
set pumheight=10

" hide the eob filler and draw splits with a box character.
set fillchars=eob:\ ,vert:│

" highlight only the line number of the current line.
set cursorline
set cursorlineopt=number

" flash matching brackets, and mark column 120.
set showmatch
set matchtime=2
set colorcolumn=120

" editing
set backspace=indent,eol,start
set clipboard=unnamedplus
set completeopt=menuone,noinsert,noselect
set sessionoptions-=options

" ctrl-a and ctrl-x count decimal, not octal.
set nrformats-=octal

" skip syntax highlighting past column 300.
set synmaxcol=300

" listchars apply only after :set list.
set listchars=tab:»·,trail:·,nbsp:␣

" better diff output.
set diffopt+=internal,algorithm:histogram,linematch:60,indent-heuristic

" file browser: netrw, stock config. :Explore opens it.
