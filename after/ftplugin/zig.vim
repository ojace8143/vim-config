" zig: 8-space indentation.
"
" vim's bundled zig ftplugin forces shiftwidth/softtabstop=4. this after/
" ftplugin loads later and wins, restoring the 8-space rule.
call void#SetIndent(8)
