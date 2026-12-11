" filetypes
"
" Vim maps *.zon -> zig by default (see $VIMRUNTIME/autoload/dist/ft.vim),
" which makes Zig tooling and indenting treat build.zig.zon as Zig source.
" ZON is not valid Zig (.{ ... } is a tuple root, not a struct), so give it
" its own filetype. The Neovim config does the same in
" ~/.config/nvim/lua/config/options.lua.
"
" `setlocal filetype=` is used rather than `setf` because `setf` does nothing
" once a filetype is already set, and Vim's own detection has already run by
" the time this script loads.

augroup void_filetypes
	autocmd!
	autocmd BufNewFile,BufRead *.zon setlocal filetype=zon
augroup END
