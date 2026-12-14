" keymaps

" leader is space.
let mapleader = " "

" project build, run, and test.

" find the project root by walking up from the current directory.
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

" run cmd in a terminal split with dir as its working directory.
function s:term(dir, cmd) abort
	execute "botright split"
	execute "lcd " . fnameescape(a:dir)
	execute "terminal " . a:cmd
endfunction

" build with zig build or make, whichever the project has.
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

" run the zig build run target.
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

" run the zig build test target.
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

" small mappings.

" clear search highlighting.
nnoremap <silent> <leader>n <Cmd>nohlsearch<CR>

" open a terminal in a new bottom split. the empty split buffer is wiped
" when the terminal replaces it, so no extra buffer is left behind.
nnoremap <silent> <leader>t <Cmd>botright new \| setlocal bufhidden=wipe \| terminal ++curwin<CR>
