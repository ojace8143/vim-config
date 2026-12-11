" keymaps
"
" <Space> is the leader, matching the Neovim setup.
let mapleader = " "

" ── Project build / run / test ─────────────────────────────────────────
" Mirrors the Neovim <leader>rb / <leader>rr / <leader>rt helpers in
" ~/.config/nvim/lua/config/keymaps.lua: locate the project root by walking
" upward from the current directory, then run the command in a terminal
" window rooted there.

" Walk upward from the current directory looking for a project marker.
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

" Run {cmd} in a terminal window whose working directory is {dir}.
function s:term(dir, cmd) abort
	execute "botright split"
	execute "lcd " . fnameescape(a:dir)
	execute "terminal " . a:cmd
endfunction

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

" ── Small quality-of-life mappings ─────────────────────────────────────

" Clear search highlighting.
nnoremap <silent> <leader>n <Cmd>nohlsearch<CR>

" Terminal in a horizontal split.
nnoremap <silent> <leader>t <Cmd>split<CR><Cmd>terminal<CR>
