" Vim script: 4-space indentation.
"
" Vim's own ftplugin sets no indent width for vim files, so without this the
" buffer would inherit the global 8. Vim script convention is narrower.
call void#SetIndent(4)
