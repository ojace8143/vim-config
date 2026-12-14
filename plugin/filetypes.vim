" filetypes

" vim maps *.zon to zig by default. give zon its own filetype.
" setlocal, not setf: setf does nothing once a filetype is already set.

augroup void_filetypes
	autocmd!
	autocmd BufNewFile,BufRead *.zon setlocal filetype=zon
augroup END
