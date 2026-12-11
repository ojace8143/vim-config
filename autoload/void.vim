" autoload/void.vim — shared helpers, loaded on demand by name.
"
" Mirrors ~/.config/nvim/lua/config/lang.lua: keeps the per-language indent
" rule in one place so each after/ftplugin/*.vim is a one-liner.

let s:save_cpo = &cpo
set cpo&vim

" Set the current buffer to hard spaces at {width} columns.
"
" {width}  tabstop, softtabstop and shiftwidth, all in columns.
function void#SetIndent(width) abort
	setlocal expandtab
	let &l:tabstop = a:width
	let &l:softtabstop = a:width
	let &l:shiftwidth = a:width
endfunction

let &cpo = s:save_cpo
unlet s:save_cpo
