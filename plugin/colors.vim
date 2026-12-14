" colors

" "rice" follows the active theme (see `rice theme`).
" pin another scheme in vimrc: let g:colorscheme_name = "name"

set termguicolors

if !exists("g:colorscheme_name")
	let g:colorscheme_name = "rice"
endif

" fall back to the built-in default if rice.vim has not been generated yet.
try
	execute "colorscheme " . g:colorscheme_name
catch
	colorscheme default
endtry
