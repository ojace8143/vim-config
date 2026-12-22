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

" fzf colors follow the active colorscheme. fzf.vim resolves these highlight
" groups to their current values when fzf launches, so switching between
" woodland and void-dark recolors fzf too (overriding any FZF_DEFAULT_OPTS).
let g:fzf_colors = {}
let g:fzf_colors['fg']       = ['fg', 'Normal']
let g:fzf_colors['bg']       = ['bg', 'Normal']
let g:fzf_colors['hl']       = ['fg', 'Comment']
let g:fzf_colors['fg+']      = ['fg', 'CursorLine', 'Normal']
let g:fzf_colors['bg+']      = ['bg', 'CursorLine']
let g:fzf_colors['hl+']      = ['fg', 'Statement']
let g:fzf_colors['info']     = ['fg', 'PreProc']
let g:fzf_colors['prompt']   = ['fg', 'Conditional']
let g:fzf_colors['pointer']  = ['fg', 'Exception']
let g:fzf_colors['marker']   = ['fg', 'Keyword']
let g:fzf_colors['spinner']  = ['fg', 'Label']
let g:fzf_colors['header']   = ['fg', 'Comment']
let g:fzf_colors['border']   = ['fg', 'WinSeparator']
let g:fzf_colors['query']    = ['fg', 'Statement']
let g:fzf_colors['disabled'] = ['fg', 'Comment']
let g:fzf_colors['label']    = ['fg', 'Title']
let g:fzf_colors['preview-fg']     = ['fg', 'Normal']
let g:fzf_colors['preview-bg']     = ['bg', 'Normal']
let g:fzf_colors['preview-border'] = ['fg', 'WinSeparator']
