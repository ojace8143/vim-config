" Vim syntax file for ZON (Zig Object Notation), e.g. build.zig.zon.
"
" ZON is Zig literal data — .{ .key = value, ... }. Zig's own syntax file is
" close, but it expects statements (fn/const/pub/...), so this is a small
" standalone highlighter that gives a zon buffer useful colors without
" pulling in the whole Zig grammar.

if exists("b:current_syntax")
	finish
endif

" Comments.
syntax match zonComment /\/\/.*$/ contains=zonTodo
syntax keyword zonTodo contained TODO FIXME XXX NOTE

" Strings, skipping over escaped characters.
syntax region zonString start=/"/ skip=/\\./ end=/"/

" Numbers: hex, binary, octal, decimal and float forms.
syntax match zonNumber /\<0x[0-9a-fA-F_]\+\>/
syntax match zonNumber /\<0b[01_]\+\>/
syntax match zonNumber /\<0o[0-7_]\+\>/
syntax match zonNumber /\<\d[0-9_]*\%(\.\d[0-9_]*\)\=\%([eE][-+]\=\d\+\)\=\>/

" Boolean and null literals.
syntax keyword zonBoolean true false
syntax keyword zonNull null

" Field names: .name used as a key (i.e. immediately before =).
syntax match zonField /\.[A-Za-z_][A-Za-z0-9_]*\ze\s*=/

" Structure punctuation and assignment.
syntax match zonPunct /[{}()\[\],]/
syntax match zonOperator /=/

" Highlight links (default, so a colorscheme can still override them).
highlight default link zonComment Comment
highlight default link zonTodo Todo
highlight default link zonString String
highlight default link zonNumber Number
highlight default link zonBoolean Boolean
highlight default link zonNull Keyword
highlight default link zonField Identifier
highlight default link zonPunct Delimiter
highlight default link zonOperator Operator

let b:current_syntax = "zon"
