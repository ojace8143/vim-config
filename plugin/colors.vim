" colors
"
" Two static colorschemes are shipped, both generated from the void-rice repo:
"   woodland   - warm espresso/walnut/moss (default)
"   void-dark  - cool gray void workstation
"
" Pick one in ~/.vim/vimrc (read before this file loads):
"
"   let g:colorscheme_name = "void-dark"
"
" or switch for the session with `:colorscheme void-dark`.
"
" The auto-generated colors/rice.vim is not used here and is gitignored, so
" `rice theme` cannot change the editor's colors on its own.

set termguicolors

if !exists("g:colorscheme_name")
	let g:colorscheme_name = "woodland"
endif

" Fall back to the built-in default only when the named scheme is missing.
" A real error inside a colorscheme file is left to surface at startup.
try
	execute "colorscheme " . g:colorscheme_name
catch /E185:/
	echohl WarningMsg
	echomsg "colorscheme not found: " . g:colorscheme_name . " (using default)"
	echohl None
	colorscheme default
endtry
