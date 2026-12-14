" void.vim: shared helpers, loaded on demand.

let s:save_cpo = &cpo
set cpo&vim

" set the buffer to spaces, {width} columns per level.
function void#SetIndent(width) abort
	setlocal expandtab
	let &l:tabstop = a:width
	let &l:softtabstop = a:width
	let &l:shiftwidth = a:width
endfunction

let &cpo = s:save_cpo
unlet s:save_cpo
