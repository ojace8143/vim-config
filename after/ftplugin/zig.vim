" Zig: 8-space indentation.
"
" Vim's bundled zig ftplugin forces shiftwidth/softtabstop=4. This after/
" ftplugin loads later and wins, restoring the 8-space rule.
"
" Note: the Neovim config also disables autoformat for Zig (zig fmt hardcodes
" 4 spaces). Vim has no format-on-save by default, so there is nothing to
" disable here.
call void#SetIndent(8)
