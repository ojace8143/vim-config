" keymaps

" leader is space.
let mapleader = " "

" build, run, and test the project.

" walk up from cwd to the project root.
function s:projectRoot() abort
	let l:markers = ["build.zig", "Makefile", "CMakeLists.txt", "compile_commands.json"]
	let l:dir = substitute(getcwd(), '/\+$', '', '')
	while 1
		for l:marker in l:markers
			if filereadable(l:dir . "/" . l:marker)
				return l:dir
			endif
		endfor
		if isdirectory(l:dir . "/.git")
			return l:dir
		endif
		let l:parent = fnamemodify(l:dir, ":h")
		if l:parent ==# l:dir
			break
		endif
		let l:dir = l:parent
	endwhile
	return getcwd()
endfunction

" run cmd in a terminal split, cwd set to dir.
function s:term(dir, cmd) abort
	execute "botright new"
	setlocal bufhidden=wipe
	execute "lcd " . fnameescape(a:dir)
	execute "terminal ++curwin " . a:cmd
endfunction

" zig build or make, whichever exists.
function s:build() abort
	let l:root = s:projectRoot()
	if filereadable(l:root . "/build.zig")
		call s:term(l:root, "zig build")
	elseif filereadable(l:root . "/Makefile")
		call s:term(l:root, "make")
	else
		echohl WarningMsg
		echomsg "no build system found in " . l:root
		echohl None
	endif
endfunction

" zig build run.
function s:run() abort
	let l:root = s:projectRoot()
	if filereadable(l:root . "/build.zig")
		call s:term(l:root, "zig build run")
	else
		echohl WarningMsg
		echomsg "no run target found in " . l:root
		echohl None
	endif
endfunction

" zig build test.
function s:test() abort
	let l:root = s:projectRoot()
	if filereadable(l:root . "/build.zig")
		call s:term(l:root, "zig build test")
	else
		echohl WarningMsg
		echomsg "no test target found in " . l:root
		echohl None
	endif
endfunction

nnoremap <silent> <leader>rb <Cmd>call <SID>build()<CR>
nnoremap <silent> <leader>rr <Cmd>call <SID>run()<CR>
nnoremap <silent> <leader>rt <Cmd>call <SID>test()<CR>

" misc.

" clear search highlight.
nnoremap <silent> <leader>n <Cmd>nohlsearch<CR>

" terminal in a bottom split, no extra buffer.
nnoremap <silent> <leader>t <Cmd>botright new \| setlocal bufhidden=wipe \| terminal ++curwin<CR>

" terminal in a right-side vertical split, no extra buffer.
nnoremap <silent> <leader>T <Cmd>botright vnew \| setlocal bufhidden=wipe \| terminal ++curwin<CR>

" leave terminal mode with a double escape.
tnoremap <Esc><Esc> <C-\><C-n>

" fuzzy find files (fzf.vim from the system package).
nnoremap <silent> <leader>f <Cmd>FZF<CR>
